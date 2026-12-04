import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tool_lab/core/tool_model.dart';
import 'package:tool_lab/theme/theme.dart';

import 'file_hub_page.dart';
import 'file_hub_state.dart';

class FileHubTool {
  FileHubTool._();

  static ToolModel get config => ToolModel(
    id: 'file-hub',
    name: 'File Hub',
    description: 'Open any file: hands it to the right tool or shows it itself',
    icon: Icons.hub_outlined,
    route: '/file-hub',
    accentColor: AppTheme.accentAmber,
    sectionId: 'utilities',
    nameL10n: (l10n) => l10n.toolNameFileHub,
    descriptionL10n: (l10n) => l10n.toolDescFileHub,
    shareTarget: const ShareTargetConfig(accept: ['*/*']),
    acceptsContentUris: true,
    androidProcessIsolated: true,
    stateProviders: () => [
      ChangeNotifierProvider<FileHubState>(create: (_) => FileHubState()),
    ],
    onClose: (context) => context.read<FileHubState>().release(),
    createPage: (sd) => FileHubPage(sharedData: sd),
  );
}
