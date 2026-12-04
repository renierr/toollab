import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tool_lab/core/tool_model.dart';
import 'package:tool_lab/theme/theme.dart';

import 'notes_sync_delegate.dart';
import 'notes_page.dart';
import 'notes_state.dart';

class NotesTool {
  NotesTool._();

  static ToolModel get config => ToolModel(
    id: 'notes',
    name: 'Notes',
    description:
        'Simple note taking tool with Markdown support and backend sync',
    icon: Icons.note_alt_outlined,
    route: '/notes',
    accentColor: AppTheme.accentTeal,
    sectionId: 'utilities',
    nameL10n: (l10n) => l10n.toolNameNotes,
    descriptionL10n: (l10n) => l10n.toolDescNotes,
    shareTarget: const ShareTargetConfig(
      accept: ['text/markdown', 'text/plain'],
    ),
    fileExtensions: ['md', 'txt', 'markdown'],
    readsDescriptorPaths: true,
    createPage: (sd) => NotesPage(sharedFile: sd?.firstFile),
    syncDelegateFactory: NotesSyncDelegate.new,
    onClose: (context) => context.read<NotesState>().release(),
    stateProviders: () => [
      ChangeNotifierProvider<NotesState>(create: (_) => NotesState()),
    ],
  );
}
