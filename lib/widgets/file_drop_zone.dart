import 'dart:io';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:desktop_drop/desktop_drop.dart';
import 'package:file_selector/file_selector.dart';
import 'package:tool_lab/core/tool_route_scope.dart';
import 'package:tool_lab/helpers/temp_file_manager.dart';
import 'package:tool_lab/services/sharing_service.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/widgets/tv_file_picker_dialog.dart';

class FileDropZone extends StatefulWidget {
  final ValueChanged<XFile>? onFileSelected;
  final ValueChanged<List<XFile>>? onFilesSelected;
  final List<String> allowedExtensions;
  final List<String>? allowedMimeTypes;
  final String typeLabel;
  final Color accentColor;
  final IconData icon;
  final String title;
  final String subtitle;
  final String? buttonLabel;
  final IconData buttonIcon;
  final List<Widget>? extraButtons;
  final bool compact;
  final bool multiple;
  final bool useAndroidStreamingPicker;

  /// Android: hands back the picked `content://` URI as the [XFile] path
  /// instead of copying the file, for consumers that can stream it.
  final bool androidContentUris;

  /// Android: hands back a read-only descriptor path (`/proc/self/fd/N`)
  /// instead of a copy. It closes with the enclosing tool, so only for
  /// tools that read by path, never write back and take the name from
  /// [XFile.name].
  final bool androidDescriptors;

  /// When the Android streaming picker is used, its cache copies are written
  /// into this scope's temp session dir and tracked here, so the owning page
  /// removes them on dispose.
  final TempFileScope? tempScope;

  const FileDropZone({
    super.key,
    this.onFileSelected,
    this.onFilesSelected,
    required this.allowedExtensions,
    required this.typeLabel,
    required this.accentColor,
    required this.title,
    required this.subtitle,
    this.allowedMimeTypes,
    this.icon = Icons.description_outlined,
    this.buttonLabel,
    this.buttonIcon = Icons.folder_open,
    this.extraButtons,
    this.compact = false,
    this.multiple = false,
    this.useAndroidStreamingPicker = false,
    this.androidContentUris = false,
    this.androidDescriptors = false,
    this.tempScope,
  }) : assert(
         onFileSelected != null || onFilesSelected != null,
         'Either onFileSelected or onFilesSelected must be provided',
       );

  @override
  State<FileDropZone> createState() => _FileDropZoneState();
}

class _FileDropZoneState extends State<FileDropZone> {
  static const _filePickerChannel = MethodChannel(
    'de.renier.tool_lab/file_picker',
  );
  bool _dragging = false;

  Future<void> _pickFile() async {
    try {
      if (await TvFilePickerDialog.shouldUse(context)) {
        if (!mounted) return;
        final files = await TvFilePickerDialog.pick(
          context,
          allowedExtensions: widget.allowedExtensions,
          allowedMimeTypes: widget.allowedMimeTypes ?? const <String>[],
          allowMultiple: widget.multiple,
        );
        if (files.isNotEmpty && mounted) {
          if (widget.onFilesSelected != null) {
            widget.onFilesSelected!(files);
          } else {
            widget.onFileSelected?.call(files.first);
          }
        }
        return;
      }
      final hasFilters =
          widget.allowedExtensions.isNotEmpty ||
          widget.allowedMimeTypes != null;
      final typeGroup = XTypeGroup(
        label: widget.typeLabel,
        extensions: widget.allowedExtensions.isNotEmpty
            ? widget.allowedExtensions
            : null,
        mimeTypes: widget.allowedMimeTypes,
      );
      if (!mounted) return;
      final descriptorOwner = widget.androidDescriptors
          ? ToolRouteScope.toolIdOf(context)
          : null;
      if (Platform.isAndroid &&
          (widget.useAndroidStreamingPicker ||
              widget.androidContentUris ||
              descriptorOwner != null)) {
        final scope = widget.tempScope;
        final result = await _filePickerChannel
            .invokeMethod<List<dynamic>>('pickFiles', {
              'multiple': widget.multiple,
              'mimeTypes': widget.allowedMimeTypes ?? const <String>[],
              'copy': !widget.androidContentUris && descriptorOwner == null,
              if (scope != null)
                'targetDir': (await TempFileManager.sessionDir).path,
            });
        final entries = (result ?? const <dynamic>[])
            .map((entry) => Map<String, dynamic>.from(entry as Map))
            .toList();
        for (final entry in entries) {
          final tempName = entry['tempName'] as String?;
          if (scope != null && tempName != null) scope.track(tempName);
        }
        final files = <XFile>[];
        for (final entry in entries) {
          final name = entry['name']! as String;
          final mimeType = entry['mimeType']! as String;
          var path = (entry['path'] ?? entry['uri'])! as String;
          if (descriptorOwner != null && entry['path'] == null) {
            final readable = await SharingService.instance.readablePathFor(
              descriptorOwner,
              path,
              name: name,
              mimeType: mimeType,
            );
            if (readable == null) continue;
            path = readable;
          }
          files.add(XFile(path, name: name, mimeType: mimeType));
        }
        if (files.isNotEmpty && mounted) {
          if (widget.onFilesSelected != null) {
            widget.onFilesSelected!(files);
          } else {
            widget.onFileSelected?.call(files.first);
          }
        }
        return;
      }
      if (widget.multiple) {
        final files = await openFiles(
          acceptedTypeGroups: hasFilters ? [typeGroup] : const <XTypeGroup>[],
        );
        if (files.isNotEmpty && mounted) {
          widget.onFilesSelected?.call(files);
        }
      } else {
        final file = await openFile(
          acceptedTypeGroups: hasFilters ? [typeGroup] : const <XTypeGroup>[],
        );
        if (file != null && mounted) {
          widget.onFileSelected?.call(file);
        }
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.widgetFileDropFailedToSelect(e.toString())),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final buttonForeground = widget.accentColor.computeLuminance() > 0.18
        ? Colors.black87
        : Colors.white;
    final buttonLabel = widget.buttonLabel ?? l10n.commonBrowseFiles;

    return DropTarget(
      onDragDone: (details) {
        setState(() => _dragging = false);
        if (details.files.isEmpty) return;

        if (widget.onFilesSelected != null) {
          final valid = details.files.where((f) {
            final name = f.name.toLowerCase();
            return widget.allowedExtensions.isEmpty ||
                widget.allowedExtensions.any(
                  (ext) => name.endsWith('.${ext.toLowerCase()}'),
                );
          }).toList();
          if (valid.isNotEmpty) {
            widget.onFilesSelected!(valid);
          }
          return;
        }

        final file = details.files.first;
        final name = file.name.toLowerCase();
        bool isValid = widget.allowedExtensions.isEmpty;
        if (!isValid) {
          for (final ext in widget.allowedExtensions) {
            if (name.endsWith('.${ext.toLowerCase()}')) {
              isValid = true;
              break;
            }
          }
        }
        if (isValid) {
          widget.onFileSelected?.call(file);
        } else {
          if (mounted) {
            final extensionsStr = widget.allowedExtensions
                .map((e) => '.$e')
                .join(' or ');
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  l10n.widgetFileDropOnlyFilesSupported(extensionsStr),
                ),
              ),
            );
          }
        }
      },
      onDragEntered: (_) => setState(() => _dragging = true),
      onDragExited: (_) => setState(() => _dragging = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          border: Border.all(
            color: _dragging ? widget.accentColor : Colors.transparent,
            width: 3,
          ),
          borderRadius: BorderRadius.circular(24),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.hasBoundedHeight
                    ? constraints.maxHeight
                    : 0.0,
              ),
              child: Center(
                child: Padding(
                  padding: EdgeInsets.all(widget.compact ? 12.0 : 24.0),
                  child: widget.compact
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              widget.icon,
                              size: 40,
                              color: widget.accentColor.withValues(alpha: 0.6),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              widget.title,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: theme.colorScheme.onSurface,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 12),
                            FilledButton.icon(
                              onPressed: _pickFile,
                              icon: Icon(widget.buttonIcon, size: 16),
                              label: Text(buttonLabel),
                              style: FilledButton.styleFrom(
                                backgroundColor: widget.accentColor,
                                foregroundColor: buttonForeground,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                            if (widget.extraButtons != null)
                              ...widget.extraButtons!,
                          ],
                        )
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              widget.icon,
                              size: 80,
                              color: widget.accentColor.withValues(alpha: 0.6),
                            ),
                            const SizedBox(height: 24),
                            Text(
                              widget.title,
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: theme.colorScheme.onSurface,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              widget.subtitle,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.onSurface.withValues(
                                  alpha: 0.5,
                                ),
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 32),
                            FilledButton.icon(
                              onPressed: _pickFile,
                              icon: Icon(widget.buttonIcon),
                              label: Text(buttonLabel),
                              style: FilledButton.styleFrom(
                                backgroundColor: widget.accentColor,
                                foregroundColor: buttonForeground,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 14,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                            if (widget.extraButtons != null)
                              ...widget.extraButtons!,
                            if (_dragging)
                              Padding(
                                padding: const EdgeInsets.only(top: 16),
                                child: Text(
                                  l10n.widgetFileDropReleaseToLoad,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: widget.accentColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                          ],
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
