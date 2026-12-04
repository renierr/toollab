import 'package:material_ui/material_ui.dart';

/// Label over a selectable value; tappable values (links) render as such.
class HubFieldRow extends StatelessWidget {
  final String label;
  final String value;
  final VoidCallback? onTap;

  const HubFieldRow({
    super.key,
    required this.label,
    required this.value,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(color: theme.hintColor),
          ),
          onTap == null
              ? SelectableText(value, style: theme.textTheme.bodyMedium)
              : InkWell(
                  onTap: onTap,
                  child: Text(
                    value,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}
