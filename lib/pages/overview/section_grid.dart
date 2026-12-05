import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:tool_lab/core/tool_model.dart';
import 'package:tool_lab/providers/app_state.dart';
import 'package:tool_lab/widgets/tool_card.dart';

class SectionGrid extends StatelessWidget {
  final List<ToolModel> sectionTools;
  final int crossAxisCount;
  final bool compact;
  final double cardWidth;
  final double childAspectRatio;

  /// Gives the first card initial focus, so a remote starts on the tools.
  final bool autofocusFirst;

  const SectionGrid({
    super.key,
    required this.sectionTools,
    required this.crossAxisCount,
    required this.compact,
    required this.cardWidth,
    required this.childAspectRatio,
    this.autofocusFirst = false,
  });

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: childAspectRatio,
        ),
        delegate: SliverChildBuilderDelegate((context, index) {
          final tool = sectionTools[index];
          return ToolCard(
            tool: tool,
            compact: compact,
            cardWidth: cardWidth,
            autofocus: autofocusFirst && index == 0,
            onTap: () {
              context.read<AppState>().recordToolUsage(tool.id);
              context.push(tool.route);
            },
          );
        }, childCount: sectionTools.length),
      ),
    );
  }
}
