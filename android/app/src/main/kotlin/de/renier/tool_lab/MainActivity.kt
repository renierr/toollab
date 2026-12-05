package de.renier.tool_lab

import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.content.res.Configuration
import android.net.wifi.WifiManager
import android.os.Build
import android.os.Bundle
import android.os.Environment
import android.provider.Settings
import android.provider.OpenableColumns
import androidx.core.app.ActivityCompat
import de.renier.tool_lab.todo.TodoNative
import io.flutter.embedding.android.FlutterFragment
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.io.FileOutputStream
import java.util.UUID

open class MainActivity : FlutterFragmentActivity() {
    private val SHORTCUTS_CHANNEL = "de.renier.tool_lab/shortcuts"
    private val FOREGROUND_RUNTIME_CHANNEL = "de.renier.tool_lab/foreground_runtime"
    private val FILE_SAVE_CHANNEL = "de.renier.tool_lab/file_save"
    private val FILE_PICKER_CHANNEL = "de.renier.tool_lab/file_picker"
    private val MULTICAST_CHANNEL = "de.renier.tool_lab/multicast"
    private val STORAGE_ACCESS_CHANNEL = "de.renier.tool_lab/storage_access"
    private val NATIVE_MEDIA_PLAYER_CHANNEL = "de.renier.tool_lab/native_media_player"
    private val TV_CHANNEL = "de.renier.tool_lab/tv"

    private var gpsInfoHelper: GpsInfoHelper? = null
    private var launchRoute: String? = null
    private var filePickerResult: MethodChannel.Result? = null
    private var filePickerTargetDir: String? = null
    private var filePickerCopy = true
    private var selfUpdateInProgress = false
    private val videoPip by lazy { VideoPipHelper(this) }

    /**
     * The foreground service living in this activity's process. Tool activities
     * that run in a process of their own have none unless they declare one.
     */
    protected open val foregroundServiceClass: Class<out ToolLabForegroundService>?
        get() = if (javaClass == MainActivity::class.java) ToolLabForegroundService::class.java else null

    // Every tool activity runs in its own process, so these statics hold one
    // engine and its engine-scoped helpers per process. The engine outlives the
    // activity while it owns background work, so a relaunch shows that work.
    companion object {
        var channel: MethodChannel? = null
        private var retainedEngine: FlutterEngine? = null
        private var systemAudioPlayerHelper: SystemAudioPlayerHelper? = null
        private var wakeLockHelper: WakeLockHelper? = null
        private var multicastLock: WifiManager.MulticastLock? = null
        private var webViewDataSeparated = false

        const val EXTRA_FROM_NOTIFICATION = "de.renier.tool_lab.fromNotification"
        private const val FILE_PICKER_REQUEST_CODE = 7412
        private const val ALIAS_PREFIX = "de.renier.tool_lab."
        private const val ALIAS_SUFFIX = "Alias"

        private fun aliasClassNameToRoute(className: String): String? {
            if (className == "${ALIAS_PREFIX}MainActivity") return null
            if (!className.startsWith(ALIAS_PREFIX)) return null
            val cleanName = className.removePrefix(ALIAS_PREFIX)
            val name = when {
                cleanName.endsWith(ALIAS_SUFFIX) -> cleanName.removeSuffix(ALIAS_SUFFIX)
                cleanName.endsWith("Activity") -> cleanName.removeSuffix("Activity")
                else -> return null
            }
            return "/${name.toKebabCase()}"
        }

        private fun String.toKebabCase(): String =
            replace(Regex("[A-Z]")) { "-${it.value.lowercase()}" }.trimStart('-')
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        separateWebViewDataPerProcess()
        super.onCreate(savedInstanceState)
        resolveLaunchRoute(intent)
        TodoNative.handleIntent(intent)
        retainedEngine?.takeIf { it.dartExecutor.isExecutingDart }?.let {
            pushLaunchRoute(it.dartExecutor.binaryMessenger)
        }
        SharingHelper.handleIntent(this, intent, null)
    }

    // Two processes sharing one WebView data dir crash; isolated tools each get
    // their own. Must run before the process creates its first WebView.
    private fun separateWebViewDataPerProcess() {
        if (webViewDataSeparated || Build.VERSION.SDK_INT < Build.VERSION_CODES.P) return
        webViewDataSeparated = true
        val process = android.app.Application.getProcessName()
        if (process == packageName) return
        try {
            android.webkit.WebView.setDataDirectorySuffix(process.substringAfterLast(':'))
        } catch (e: IllegalStateException) {
            android.util.Log.w("MainActivity", "WebView already initialized: ${e.message}")
        }
    }

    override fun createFlutterFragment(): FlutterFragment =
        super.createFlutterFragment().apply {
            // The new-engine fragment otherwise destroys our retained engine.
            requireArguments().putBoolean("destroy_engine_with_fragment", false)
        }

    override fun provideFlutterEngine(context: Context): FlutterEngine =
        retainedEngine ?: FlutterEngine(context.applicationContext).also { retainedEngine = it }

    override fun onNewIntent(intent: Intent) {
        val isMainLauncherIntent = intent.action == Intent.ACTION_MAIN &&
                intent.hasCategory(Intent.CATEGORY_LAUNCHER) &&
                intent.component?.className == "de.renier.tool_lab.MainActivity"
        if (isMainLauncherIntent || intent.getBooleanExtra(EXTRA_FROM_NOTIFICATION, false)) {
            return
        }

        super.onNewIntent(intent)
        setIntent(intent)
        val messenger = flutterEngine?.dartExecutor?.binaryMessenger
        resolveLaunchRoute(intent)
        TodoNative.handleIntent(intent)
        SharingHelper.handleIntent(this, intent, messenger)
        if (messenger != null) pushLaunchRoute(messenger)
    }

    // Keep launchRoute until Dart acknowledges: a push that lands before the
    // Dart handler is registered is dropped, and getLaunchRoute must still find it.
    private fun pushLaunchRoute(messenger: BinaryMessenger) {
        val route = launchRoute ?: return
        MethodChannel(messenger, SHORTCUTS_CHANNEL).invokeMethod(
            "onShortcutRoute",
            route,
            object : MethodChannel.Result {
                override fun success(result: Any?) {
                    if (launchRoute == route) launchRoute = null
                }

                override fun error(code: String, message: String?, details: Any?) {}

                override fun notImplemented() {}
            },
        )
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode != FILE_PICKER_REQUEST_CODE) return

        val result = filePickerResult ?: return
        filePickerResult = null
        if (resultCode != RESULT_OK || data == null) {
            result.success(emptyList<Map<String, String>>())
            return
        }

        val uris = buildList {
            data.clipData?.let { clip ->
                for (index in 0 until clip.itemCount) add(clip.getItemAt(index).uri)
            } ?: data.data?.let(::add)
        }
        val targetDir = filePickerTargetDir
        filePickerTargetDir = null
        if (!filePickerCopy) {
            filePickerCopy = true
            result.success(uris.map(::pickedUriEntry))
            return
        }
        Thread {
            try {
                val files = uris.map { uri -> copyPickedFileToCache(uri, targetDir) }
                runOnUiThread { result.success(files) }
            } catch (e: Exception) {
                runOnUiThread { result.error("PICK_ERROR", e.message, null) }
            }
        }.start()
    }

    // The read grant lasts as long as this activity, enough for streaming.
    private fun pickedUriEntry(uri: android.net.Uri): Map<String, String> {
        var name = "file"
        contentResolver.query(uri, arrayOf(OpenableColumns.DISPLAY_NAME), null, null, null)?.use { cursor ->
            if (cursor.moveToFirst()) name = cursor.getString(0) ?: name
        }
        return mapOf(
            "uri" to uri.toString(),
            "name" to name,
            "mimeType" to (contentResolver.getType(uri) ?: "application/octet-stream"),
        )
    }

    // Writes into the Dart-side temp session dir when one is supplied, so the
    // copy is covered by TempFileManager's tracked/session/orphan cleanup.
    private fun copyPickedFileToCache(uri: android.net.Uri, targetDir: String?): Map<String, String> {
        var name = "file"
        contentResolver.query(uri, arrayOf(OpenableColumns.DISPLAY_NAME), null, null, null)?.use { cursor ->
            if (cursor.moveToFirst()) {
                name = cursor.getString(0) ?: name
            }
        }
        name = normalizeDuplicateSuffix(name)
        val safeName = name.replace(Regex("[\\\\/:*?\"<>|]"), "_")
        // Without a Dart temp dir nothing deletes these copies; drop old ones here.
        val directory = targetDir?.let { File(it) }
            ?: File(cacheDir, "fast_drop").let { root ->
                val cutoff = System.currentTimeMillis() - 24L * 60 * 60 * 1000
                root.listFiles()?.filter { it.lastModified() < cutoff }?.forEach { it.deleteRecursively() }
                File(root, UUID.randomUUID().toString())
            }
        directory.mkdirs()
        val output = uniqueFile(directory, safeName)
        contentResolver.openInputStream(uri)?.use { input ->
            FileOutputStream(output).use { outputStream ->
                input.copyTo(outputStream, bufferSize = 64 * 1024)
            }
        } ?: throw IllegalStateException("Unable to open selected file")
        return mapOf(
            "path" to output.path,
            "name" to name,
            "tempName" to output.name,
            "mimeType" to (contentResolver.getType(uri) ?: "application/octet-stream"),
        )
    }

    private fun uniqueFile(directory: File, safeName: String): File {
        val candidate = File(directory, safeName)
        if (!candidate.exists()) return candidate
        val dot = safeName.lastIndexOf('.')
        val base = if (dot > 0) safeName.substring(0, dot) else safeName
        val extension = if (dot > 0) safeName.substring(dot) else ""
        var counter = 1
        while (true) {
            val next = File(directory, "${base}_$counter$extension")
            if (!next.exists()) return next
            counter++
        }
    }

    private fun normalizeDuplicateSuffix(name: String): String {
        val match = Regex("^(.+)(\\.[^./]+) \\((\\d+)\\)$").matchEntire(name)
            ?: return name
        return "${match.groupValues[1]} (${match.groupValues[3]})${match.groupValues[2]}"
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        super.cleanUpFlutterEngine(flutterEngine)
        systemAudioPlayerHelper?.activity = null
        wakeLockHelper?.detach()
    }

    override fun onUserLeaveHint() {
        super.onUserLeaveHint()
        videoPip.onUserLeaveHint()
    }

    override fun onPictureInPictureModeChanged(isInPictureInPictureMode: Boolean, newConfig: Configuration) {
        super.onPictureInPictureModeChanged(isInPictureInPictureMode, newConfig)
        // Closing the window stops the activity; expanding it keeps it started.
        val stopped = !lifecycle.currentState.isAtLeast(androidx.lifecycle.Lifecycle.State.STARTED)
        videoPip.onPipModeChanged(isInPictureInPictureMode, stopped)
    }

    override fun onDestroy() {
        videoPip.dispose()
        gpsInfoHelper?.stopGpsInfoUpdates()
        gpsInfoHelper = null
        super.onDestroy()
        if (selfUpdateInProgress && !isChangingConfigurations && !ToolLabForegroundService.isActive) {
            releaseEngine()
        }
    }

    private fun releaseEngine() {
        channel = null
        systemAudioPlayerHelper?.releasePlayer()
        systemAudioPlayerHelper = null
        wakeLockHelper?.releasePartial()
        wakeLockHelper = null
        multicastLock?.takeIf { it.isHeld }?.release()
        multicastLock = null
        retainedEngine?.destroy()
        retainedEngine = null
    }

    private fun resolveLaunchRoute(intent: Intent?) {
        if (intent == null) return
        if (intent.getBooleanExtra(EXTRA_FROM_NOTIFICATION, false)) {
            launchRoute = null
            return
        }
        if (intent.hasExtra("route")) {
            launchRoute = intent.getStringExtra("route")
            return
        }
        val aliasRoute = intent.component?.className?.let { aliasClassNameToRoute(it) }
            ?: aliasClassNameToRoute(javaClass.name)
        if (aliasRoute != null) {
            launchRoute = aliasRoute
            return
        }
        val action = intent.action
        if (action == Intent.ACTION_SEND || action == Intent.ACTION_SEND_MULTIPLE || action == Intent.ACTION_VIEW) {
            // Sharing intent - handled separately via SharingHelper
            return
        }
    }

    // A TV reports UI_MODE_TYPE_TELEVISION or Leanback; phones and tablets never do.
    private fun isTelevisionDisplay(): Boolean {
        val uiMode = resources.configuration.uiMode and Configuration.UI_MODE_TYPE_MASK
        return uiMode == Configuration.UI_MODE_TYPE_TELEVISION ||
            packageManager.hasSystemFeature(PackageManager.FEATURE_LEANBACK)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val messenger = flutterEngine.dartExecutor.binaryMessenger

        HealthConnectSettingsHelper(this).registerChannel(messenger)

        TodoNative.register(this, messenger)

        InstalledAppsHelper.register(this, messenger)

        ClipboardImageHelper.register(this, messenger)

        TextToSpeechHelper.register(this, messenger)

        VideoFrameHelper.register(this, messenger)

        videoPip.register(messenger)

        VideoSystemHelper.register(this, messenger)

        MethodChannel(messenger, TV_CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "isTelevision" -> result.success(isTelevisionDisplay())
                else -> result.notImplemented()
            }
        }

        MethodChannel(messenger, FILE_PICKER_CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "pickFiles" -> {
                    if (filePickerResult != null) {
                        result.error("PICK_IN_PROGRESS", "A file picker is already open", null)
                        return@setMethodCallHandler
                    }
                    filePickerResult = result
                    filePickerTargetDir = call.argument<String>("targetDir")
                    filePickerCopy = call.argument<Boolean>("copy") ?: true
                    val allowMultiple = call.argument<Boolean>("multiple") ?: false
                    val mimeTypes = call.argument<List<String>>("mimeTypes") ?: emptyList()
                    startActivityForResult(
                        Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
                            addCategory(Intent.CATEGORY_OPENABLE)
                            type = "*/*"
                            putExtra(Intent.EXTRA_ALLOW_MULTIPLE, allowMultiple)
                            if (mimeTypes.isNotEmpty()) {
                                putExtra(Intent.EXTRA_MIME_TYPES, mimeTypes.toTypedArray())
                            }
                        },
                        FILE_PICKER_REQUEST_CODE,
                    )
                }
                else -> result.notImplemented()
            }
        }

        MethodChannel(messenger, MULTICAST_CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "setEnabled" -> {
                    val enabled = call.argument<Boolean>("enabled") ?: false
                    if (enabled) {
                        val wifiManager = applicationContext.getSystemService(WIFI_SERVICE) as WifiManager
                        if (multicastLock == null) {
                            multicastLock = wifiManager.createMulticastLock("tool_lab_fast_drop").apply {
                                setReferenceCounted(false)
                            }
                        }
                        multicastLock?.takeIf { !it.isHeld }?.acquire()
                    } else {
                        multicastLock?.takeIf { it.isHeld }?.release()
                    }
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }

        MethodChannel(messenger, STORAGE_ACCESS_CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "hasAllFilesAccess" -> result.success(
                    Build.VERSION.SDK_INT < Build.VERSION_CODES.R || Environment.isExternalStorageManager(),
                )
                "requestAllFilesAccess" -> {
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R && !Environment.isExternalStorageManager()) {
                        startActivity(Intent(Settings.ACTION_MANAGE_APP_ALL_FILES_ACCESS_PERMISSION).apply {
                            data = android.net.Uri.parse("package:$packageName")
                        })
                    }
                    result.success(null)
                }
                "externalStoragePath" -> result.success(Environment.getExternalStorageDirectory().absolutePath)
                else -> result.notImplemented()
            }
        }

        MethodChannel(messenger, NATIVE_MEDIA_PLAYER_CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "open" -> {
                    val path = call.argument<String>("path")
                    val mimeType = call.argument<String>("mimeType")
                    if (path == null || mimeType == null) {
                        result.error("INVALID_ARGS", "path and mimeType required", null)
                        return@setMethodCallHandler
                    }
                    try {
                        val parsed = android.net.Uri.parse(path)
                        val uri = if (parsed.scheme == "http" || parsed.scheme == "https") {
                            parsed
                        } else {
                            FileSaveHelper.getUriForPath(this, path)
                        }
                        startActivity(Intent(this, NativeMediaPlayerActivity::class.java).apply {
                            setDataAndType(uri, mimeType)
                            addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
                        })
                        result.success(null)
                    } catch (e: Exception) {
                        result.error("MEDIA_PLAYER_ERROR", e.message, null)
                    }
                }
                else -> result.notImplemented()
            }
        }

        // Engine-scoped helpers register once; a reattaching activity only rebinds.
        val systemAudio = systemAudioPlayerHelper
            ?: SystemAudioPlayerHelper(applicationContext).also {
                systemAudioPlayerHelper = it
                it.register(messenger)
            }
        systemAudio.activity = this

        // Register custom helpers
        SharingHelper.registerChannel(this, messenger)

        val wakeLock = wakeLockHelper
            ?: WakeLockHelper(applicationContext).also {
                wakeLockHelper = it
                it.registerChannel(messenger)
            }
        wakeLock.attach(this)

        val gps = GpsInfoHelper(this)
        gpsInfoHelper = gps
        gps.registerChannel(messenger)

        DeviceInfoHelper.registerChannels(this, messenger)
        ToolBiometricStorage.register(applicationContext, messenger)
        Pbkdf2Helper.register(messenger)

        // Foreground Runtime MethodChannel
        val channelInstance = MethodChannel(messenger, FOREGROUND_RUNTIME_CHANNEL)
        channel = channelInstance
        val serviceClass = foregroundServiceClass
        channelInstance.setMethodCallHandler { call, result ->
            // The handler outlives this activity while the engine is retained,
            // so service calls go through the application context.
            val context = applicationContext
            if (serviceClass == null && call.method != "requestNotificationPermission") {
                android.util.Log.w("ToolLabFGS", "No foreground service in this process: ${call.method}")
                result.success(false)
                return@setMethodCallHandler
            }
            when (call.method) {
                "start" -> {
                    val title = call.argument<String>("title") ?: "ToolLab active"
                    val text = call.argument<String>("text") ?: "Running in background"
                    val actions = call.argument<List<String>>("actions")
                    val media = call.argument<Map<String, Any?>>("media")
                    ToolLabForegroundService.start(
                        context,
                        serviceClass!!,
                        title,
                        text,
                        actions,
                        media,
                        call.argument<List<String>>("serviceTypes"),
                        (call.argument<Number>("chronometerSinceMs"))?.toLong(),
                        call.argument<Number>("progress")?.toInt(),
                        call.argument<Number>("progressMax")?.toInt(),
                    )
                    result.success(true)
                }
                "update" -> {
                    val title = call.argument<String>("title") ?: "ToolLab active"
                    val text = call.argument<String>("text") ?: "Running in background"
                    val actions = call.argument<List<String>>("actions")
                    val media = call.argument<Map<String, Any?>>("media")
                    ToolLabForegroundService.update(
                        context,
                        serviceClass!!,
                        title,
                        text,
                        actions,
                        media,
                        call.argument<List<String>>("serviceTypes"),
                        (call.argument<Number>("chronometerSinceMs"))?.toLong(),
                        call.argument<Number>("progress")?.toInt(),
                        call.argument<Number>("progressMax")?.toInt(),
                    )
                    result.success(true)
                }
                "playbackState" -> {
                    val positionMs = (call.argument<Number>("positionMs") ?: 0).toLong()
                    val playing = call.argument<Boolean>("playing") ?: false
                    ToolLabForegroundService.updatePlayback(context, serviceClass!!, positionMs, playing)
                    result.success(true)
                }
                "stop" -> {
                    ToolLabForegroundService.stop(context, serviceClass!!)
                    result.success(true)
                }
                "requestNotificationPermission" -> {
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU &&
                        !isDestroyed &&
                        !isTelevisionDisplay()
                    ) {
                        if (checkSelfPermission(
                                android.Manifest.permission.POST_NOTIFICATIONS,
                            ) != PackageManager.PERMISSION_GRANTED
                        ) {
                            ActivityCompat.requestPermissions(
                                this,
                                arrayOf(android.Manifest.permission.POST_NOTIFICATIONS),
                                1001,
                            )
                        }
                    }
                    result.success(true)
                }
                else -> {
                    result.notImplemented()
                }
            }
        }

        // Shortcuts MethodChannel
        MethodChannel(messenger, SHORTCUTS_CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "getLaunchRoute" -> {
                        result.success(launchRoute)
                        launchRoute = null
                    }
                    "pinShortcut" -> {
                        val toolId = call.argument<String>("id")
                        val toolName = call.argument<String>("name")
                        if (toolId == null || toolName == null) {
                            result.error("INVALID_ARGS", "tool id and name required", null)
                            return@setMethodCallHandler
                        }
                        val success = ShortcutHelper.pinShortcut(this, toolId, toolName)
                        result.success(success)
                    }
                    "removeShortcut" -> {
                        val toolId = call.argument<String>("id")
                        if (toolId == null) {
                            result.error("INVALID_ARGS", "tool id required", null)
                            return@setMethodCallHandler
                        }
                        ShortcutHelper.removeShortcut(this, toolId)
                        result.success(true)
                    }
                    "setDrawerIconEnabled" -> {
                        val toolId = call.argument<String>("id")
                        val enabled = call.argument<Boolean>("enabled")
                        if (toolId == null || enabled == null) {
                            result.error("INVALID_ARGS", "tool id and enabled state required", null)
                            return@setMethodCallHandler
                        }
                        ShortcutHelper.setDrawerIconEnabled(this, toolId, enabled)
                        result.success(true)
                    }
                    else -> {
                        result.notImplemented()
                    }
                }
            }

        // A retained engine asked for its launch route long ago, so a relaunch
        // into it has to push the new one.
        if (flutterEngine.dartExecutor.isExecutingDart) pushLaunchRoute(messenger)

        // File Save MethodChannel
        MethodChannel(messenger, FILE_SAVE_CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "saveToDownloads" -> {
                        val bytes = call.argument<ByteArray>("bytes")
                        val fileName = call.argument<String>("fileName")
                        val mimeType = call.argument<String>("mimeType") ?: "application/octet-stream"
                        if (bytes == null || fileName == null) {
                            result.error("INVALID_ARGS", "bytes and fileName required", null)
                            return@setMethodCallHandler
                        }
                        try {
                            val savedInfo = FileSaveHelper.saveToDownloads(this, bytes, fileName, mimeType)
                            result.success(savedInfo)
                        } catch (e: Exception) {
                            result.error("SAVE_ERROR", e.message, null)
                        }
                    }
                    "saveToDownloadsFromPath" -> {
                        val sourcePath = call.argument<String>("sourcePath")
                        val fileName = call.argument<String>("fileName")
                        val mimeType = call.argument<String>("mimeType") ?: "application/octet-stream"
                        if (sourcePath == null || fileName == null) {
                            result.error("INVALID_ARGS", "sourcePath and fileName required", null)
                            return@setMethodCallHandler
                        }
                        try {
                            val savedInfo = FileSaveHelper.saveToDownloadsFromPath(this, sourcePath, fileName, mimeType)
                            result.success(savedInfo)
                        } catch (e: Exception) {
                            result.error("SAVE_ERROR", e.message, null)
                        }
                    }
                    "createDownloadsFilePath" -> {
                        val fileName = call.argument<String>("fileName")
                        if (fileName == null) {
                            result.error("INVALID_ARGS", "fileName required", null)
                            return@setMethodCallHandler
                        }
                        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R && !Environment.isExternalStorageManager()) {
                            result.error("STORAGE_PERMISSION", "All files access is required for a direct Downloads export", null)
                            return@setMethodCallHandler
                        }
                        try {
                            val downloadsDir = Environment.getExternalStoragePublicDirectory(
                                Environment.DIRECTORY_DOWNLOADS
                            )
                            if (!downloadsDir.exists() && !downloadsDir.mkdirs()) {
                                throw Exception("Failed to create Downloads directory")
                            }
                            val resolvedName = FileSaveHelper.resolveUniqueFileNameInDirectory(downloadsDir, fileName)
                            val file = File(downloadsDir, resolvedName)
                            result.success(file.absolutePath)
                        } catch (e: Exception) {
                            result.error("SAVE_ERROR", e.message, null)
                        }
                    }
                    "openFile" -> {
                        val uriString = call.argument<String>("uri")
                        val mimeType = call.argument<String>("mimeType") ?: "*/*"
                        if (uriString == null) {
                            result.error("INVALID_ARGS", "uri required", null)
                            return@setMethodCallHandler
                        }
                        Thread {
                            try {
                                val selfUpdate = FileSaveHelper.openFile(this, uriString, mimeType)
                                runOnUiThread {
                                    result.success(true)
                                    // A Flutter surface still visible when the update kills us hangs Pixel 10.
                                    if (selfUpdate) {
                                        selfUpdateInProgress = true
                                        finishAndRemoveTask()
                                    }
                                }
                            } catch (e: Exception) {
                                runOnUiThread { result.error("OPEN_ERROR", e.message, null) }
                            }
                        }.start()
                    }
                    "showSystemNotification" -> {
                        val fileName = call.argument<String>("fileName")
                        val uriString = call.argument<String>("uri")
                        val mimeType = call.argument<String>("mimeType") ?: "*/*"
                        if (fileName == null || uriString == null) {
                            result.error("INVALID_ARGS", "fileName and uri required", null)
                            return@setMethodCallHandler
                        }
                        try {
                            FileSaveHelper.showSystemNotification(this, this, fileName, uriString, mimeType)
                            result.success(true)
                        } catch (e: Exception) {
                            result.error("NOTIFICATION_ERROR", e.message, null)
                        }
                    }
                    else -> {
                        result.notImplemented()
                    }
                }
            }
    }
}

class CalculatorActivity : MainActivity()
class PdfViewerActivity : MainActivity()
class FileManagerActivity : MainActivity() {
    override val foregroundServiceClass: Class<out ToolLabForegroundService>
        get() = FileManagerForegroundService::class.java
}
class TextEditorActivity : MainActivity()
class RicochetActivity : MainActivity()
class Twenty48Activity : MainActivity()
class ChaindropActivity : MainActivity()
class LumaWellActivity : MainActivity()
class DriftBloomActivity : MainActivity()
class DepotActivity : MainActivity()
class NewsActivity : MainActivity()
class TotpAuthActivity : MainActivity()
class XFeedActivity : MainActivity() {
    override val foregroundServiceClass: Class<out ToolLabForegroundService>
        get() = XFeedForegroundService::class.java
}
class TodoActivity : MainActivity()
class WeatherActivity : MainActivity()
class FileHubActivity : MainActivity(), StreamingShareTarget {
    override val shareRoute = "/file-hub"
}
