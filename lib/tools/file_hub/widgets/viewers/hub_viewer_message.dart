import 'package:material_ui/material_ui.dart';

class HubViewerMessage extends StatelessWidget {
  final IconData icon;
  final String message;

  const HubViewerMessage({
    super.key,
    required this.icon,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 12,
          children: [
            Icon(icon, size: 40, color: theme.hintColor),
            SelectableText(message, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
