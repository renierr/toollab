import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/widgets/responsive_alert_dialog.dart';

enum UnsavedChangesAction { keepEditing, discard, save }

/// Prompts the user to save, discard, or keep editing when leaving a form
/// with unsaved changes.
class UnsavedChangesDialog {
  UnsavedChangesDialog._();

  static Future<UnsavedChangesAction> show(
    BuildContext context, {
    bool canSave = true,
    String? saveLabel,
  }) async {
    final l10n = AppLocalizations.of(context);
    final result = await showDialog<UnsavedChangesAction>(
      context: context,
      builder: (dialogContext) => ResponsiveAlertDialog(
        title: Text(l10n.unsavedChangesTitle),
        content: Text(l10n.unsavedChangesMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(
              dialogContext,
            ).pop(UnsavedChangesAction.keepEditing),
            child: Text(l10n.unsavedChangesKeepEditing),
          ),
          TextButton(
            onPressed: () =>
                Navigator.of(dialogContext).pop(UnsavedChangesAction.discard),
            child: Text(l10n.unsavedChangesDiscard),
          ),
          if (canSave)
            FilledButton(
              onPressed: () =>
                  Navigator.of(dialogContext).pop(UnsavedChangesAction.save),
              child: Text(saveLabel ?? l10n.commonSave),
            ),
        ],
      ),
    );
    return result ?? UnsavedChangesAction.keepEditing;
  }
}
