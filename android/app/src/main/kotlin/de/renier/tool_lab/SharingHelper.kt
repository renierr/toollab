package de.renier.tool_lab

import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Handler
import android.os.Looper
import android.os.ParcelFileDescriptor
import android.provider.OpenableColumns
import android.system.Os
import android.system.OsConstants
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.io.FileOutputStream

/** A tool activity that receives shares itself, as streams instead of copies. */
interface StreamingShareTarget {
    val shareRoute: String
}

object SharingHelper {
    private const val SHARING_CHANNEL = "de.renier.tool_lab/sharing"
    private var pendingSharedFiles: List<Map<String, String>>? = null

    fun handleIntent(context: Context, intent: Intent?, messenger: BinaryMessenger?) {
        if (intent == null) return
        val action = intent.action
        val isSend = action == Intent.ACTION_SEND
        val isSendMultiple = action == Intent.ACTION_SEND_MULTIPLE
        val isView = action == Intent.ACTION_VIEW

        if (isSend || isSendMultiple || isView) {
            val uris = when {
                isSendMultiple -> {
                    intent.getParcelableArrayListExtra<Uri>(Intent.EXTRA_STREAM)
                }
                isSend -> {
                    intent.getParcelableExtra<Uri>(Intent.EXTRA_STREAM)?.let { arrayListOf(it) }
                }
                else -> {
                    intent.data?.let { arrayListOf(it) }
                }
            }

            if (uris != null && uris.isNotEmpty()) {
                val shareTarget = context as? StreamingShareTarget
                try {
                    val filesList = mutableListOf<Map<String, String>>()
                    for (uri in uris) {
                        val mimeType = intent.type ?: context.contentResolver.getType(uri) ?: "application/octet-stream"
                        var name = "shared_file"
                        var path: String? = null

                        if (uri.scheme == "file") {
                            path = uri.path
                            if (path != null) {
                                name = File(path).name
                            }
                        }

                        var contentUri: String? = null
                        if (path == null) {
                            name = displayName(context, uri) ?: name
                            // Content streams from the provider; once the target tool is
                            // known, Dart opens a descriptor or asks for one copy.
                            if (uri.scheme == "content") {
                                contentUri = uri.toString()
                                path = ""
                            } else {
                                path = copyToCache(context, uri, name)
                            }
                        }

                        if (path != null) {
                            filesList.add(buildMap {
                                put("path", path)
                                put("name", name)
                                put("mimeType", mimeType)
                                contentUri?.let { put("contentUri", it) }
                                shareTarget?.let { put("targetRoute", it.shareRoute) }
                            })
                        }
                    }

                    pendingSharedFiles = filesList

                    // If app is already running, notify Flutter immediately
                    if (messenger != null) {
                        if (filesList.size == 1) {
                            MethodChannel(messenger, SHARING_CHANNEL).invokeMethod("onSharedFile", filesList.first())
                        } else if (filesList.size > 1) {
                            MethodChannel(messenger, SHARING_CHANNEL).invokeMethod("onSharedFiles", filesList)
                        }
                    }
                } catch (e: Exception) {
                    e.printStackTrace()
                }
            }
        }
    }

    private fun displayName(context: Context, uri: Uri): String? =
        context.contentResolver.query(uri, arrayOf(OpenableColumns.DISPLAY_NAME), null, null, null)?.use {
            if (it.moveToFirst()) it.getString(0) else null
        }

    /**
     * A readable, seekable path for [uri] without copying it, or null when the
     * provider hands out a pipe. The caller closes the fd via "closeDescriptor".
     */
    private fun openDescriptor(context: Context, uri: Uri): Map<String, Any>? {
        val pfd = context.contentResolver.openFileDescriptor(uri, "r") ?: return null
        val regular = try {
            OsConstants.S_ISREG(Os.fstat(pfd.fileDescriptor).st_mode)
        } catch (_: Exception) {
            false
        }
        if (!regular) {
            pfd.close()
            return null
        }
        val path = "/proc/self/fd/${pfd.fd}"
        // Reopening the fd path rechecks the file's own permissions; a file in
        // the sender's private dir fails that, so it needs a copy instead.
        val reopenable = try {
            Os.close(Os.open(path, OsConstants.O_RDONLY, 0))
            true
        } catch (_: Exception) {
            false
        }
        if (!reopenable) {
            pfd.close()
            return null
        }
        val fd = pfd.detachFd()
        return mapOf("fd" to fd, "path" to path)
    }

    private fun pruneOldCopies(dir: File) {
        val cutoff = System.currentTimeMillis() - SHARED_COPY_MAX_AGE_MS
        dir.listFiles()?.forEach { if (it.lastModified() < cutoff) it.delete() }
    }

    private const val SHARED_COPY_MAX_AGE_MS = 24L * 60 * 60 * 1000

    // Without targetDir the copy outlives Dart's temp sessions, so old ones are pruned here.
    private fun copyToCache(context: Context, uri: Uri, name: String, targetDir: String? = null): String {
        val cacheDir = targetDir?.let(::File) ?: File(context.cacheDir, "shared_files").also(::pruneOldCopies)
        if (!cacheDir.exists()) cacheDir.mkdirs()
        val cleanName = name.replace("[^a-zA-Z0-9._-]".toRegex(), "_")
        var tempFile = File(cacheDir, cleanName)
        if (tempFile.exists()) {
            val base = cleanName.substringBeforeLast(".")
            val ext = cleanName.substringAfterLast(".", "")
            val extSuffix = if (ext.isNotEmpty()) ".$ext" else ""
            var counter = 1
            while (tempFile.exists()) {
                tempFile = File(cacheDir, "${base}_$counter$extSuffix")
                counter++
            }
        }
        context.contentResolver.openInputStream(uri).use { input ->
            FileOutputStream(tempFile).use { output ->
                input?.copyTo(output)
            }
        }
        return tempFile.absolutePath
    }

    fun registerChannel(context: Context, messenger: BinaryMessenger) {
        val appContext = context.applicationContext
        MethodChannel(messenger, SHARING_CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "materialize" -> {
                        val uri = call.argument<String>("uri")
                        val name = call.argument<String>("name") ?: "shared_file"
                        val targetDir = call.argument<String>("targetDir")
                        if (uri == null) {
                            result.error("INVALID_ARGS", "uri required", null)
                            return@setMethodCallHandler
                        }
                        val main = Handler(Looper.getMainLooper())
                        Thread {
                            try {
                                val path = copyToCache(appContext, Uri.parse(uri), name, targetDir)
                                main.post { result.success(path) }
                            } catch (e: Exception) {
                                main.post { result.error("COPY_FAILED", e.message, null) }
                            }
                        }.start()
                    }
                    "openDescriptor" -> {
                        val uri = call.argument<String>("uri")
                        if (uri == null) {
                            result.error("INVALID_ARGS", "uri required", null)
                            return@setMethodCallHandler
                        }
                        // Cloud providers may download before handing out the fd.
                        val main = Handler(Looper.getMainLooper())
                        Thread {
                            try {
                                val opened = openDescriptor(appContext, Uri.parse(uri))
                                main.post { result.success(opened) }
                            } catch (e: Exception) {
                                main.post { result.error("OPEN_FAILED", e.message, null) }
                            }
                        }.start()
                    }
                    "closeDescriptor" -> {
                        call.argument<Int>("fd")?.let { fd ->
                            try {
                                ParcelFileDescriptor.adoptFd(fd).close()
                            } catch (_: Exception) {
                            }
                        }
                        result.success(true)
                    }
                    "probe" -> {
                        val uri = call.argument<String>("uri")
                        val length = call.argument<Int>("length") ?: 4096
                        if (uri == null) {
                            result.error("INVALID_ARGS", "uri required", null)
                            return@setMethodCallHandler
                        }
                        val main = Handler(Looper.getMainLooper())
                        Thread {
                            try {
                                val parsed = Uri.parse(uri)
                                val size = appContext.contentResolver
                                    .query(parsed, arrayOf(OpenableColumns.SIZE), null, null, null)
                                    ?.use { if (it.moveToFirst() && !it.isNull(0)) it.getLong(0) else null }
                                val head = appContext.contentResolver.openInputStream(parsed)?.use { input ->
                                    val buffer = ByteArray(length)
                                    var read = 0
                                    while (read < length) {
                                        val n = input.read(buffer, read, length - read)
                                        if (n < 0) break
                                        read += n
                                    }
                                    buffer.copyOf(read)
                                } ?: ByteArray(0)
                                main.post { result.success(mapOf("size" to size, "head" to head)) }
                            } catch (e: Exception) {
                                main.post { result.error("PROBE_FAILED", e.message, null) }
                            }
                        }.start()
                    }
                    "getSharedFile" -> {
                        result.success(pendingSharedFiles?.firstOrNull())
                        pendingSharedFiles = null
                    }
                    "clearSharedFile" -> {
                        pendingSharedFiles = null
                        result.success(true)
                    }
                    "getSharedFiles" -> {
                        result.success(pendingSharedFiles)
                        pendingSharedFiles = null
                    }
                    "clearSharedFiles" -> {
                        pendingSharedFiles = null
                        result.success(true)
                    }
                    else -> {
                        result.notImplemented()
                    }
                }
            }
    }
}
