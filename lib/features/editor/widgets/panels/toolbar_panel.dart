import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../providers/editor_provider.dart';

class ToolbarPanel extends ConsumerWidget {
  const ToolbarPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activePanel = ref.watch(activePanelProvider);

    return Container(
      height: 72,
      color: AppColors.surface,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        children: [
          _ToolItem(
            icon: Icons.content_cut,
            label: 'Trim',
            panel: EditorPanel.trim,
            active: activePanel,
          ),
          _ToolItem(
            icon: Icons.auto_fix_high,
            label: 'Filter',
            panel: EditorPanel.filter,
            active: activePanel,
          ),
          _ToolItem(
            icon: Icons.tune,
            label: 'Adjust',
            panel: EditorPanel.adjust,
            active: activePanel,
          ),
          _ToolItem(
            icon: Icons.text_fields,
            label: 'Text',
            panel: EditorPanel.text,
            active: activePanel,
          ),
          _ToolItem(
            icon: Icons.music_note_outlined,
            label: 'Audio',
            panel: EditorPanel.audio,
            active: activePanel,
          ),
          _ToolItem(
            icon: Icons.speed,
            label: 'Speed',
            panel: EditorPanel.speed,
            active: activePanel,
          ),
          _ToolItem(
            icon: Icons.switch_video_outlined,
            label: 'Transition',
            panel: EditorPanel.transition,
            active: activePanel,
          ),
        ],
      ),
    );
  }
}

class _ToolItem extends ConsumerWidget {
  final IconData icon;
  final String label;
  final EditorPanel panel;
  final EditorPanel active;

  const _ToolItem({
    required this.icon,
    required this.label,
    required this.panel,
    required this.active,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isActive = active == panel;
    return GestureDetector(
      onTap: () {
        ref.read(activePanelProvider.notifier).state =
            isActive ? EditorPanel.none : panel;
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: isActive
              ? AppColors.primary.withOpacity(0.2)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: isActive
              ? Border.all(color: AppColors.primary, width: 1)
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isActive
                  ? AppColors.primary
                  : AppColors.textSecondary,
              size: 22,
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                color: isActive
                    ? AppColors.primary
                    : AppColors.textSecondary,
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
