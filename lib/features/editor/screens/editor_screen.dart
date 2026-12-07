import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../providers/editor_provider.dart';
import '../widgets/preview/video_preview.dart';
import '../widgets/timeline/timeline_widget.dart';
import '../widgets/panels/toolbar_panel.dart';
import '../widgets/panels/filter_panel.dart';
import '../widgets/panels/speed_panel.dart';
import '../widgets/panels/text_panel.dart';
import '../widgets/panels/trim_panel.dart';
import 'export_screen.dart';

class EditorScreen extends ConsumerWidget {
  const EditorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final project    = ref.watch(editorProvider);
    final playback   = ref.watch(playbackProvider);
    final activePanel = ref.watch(activePanelProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(project.name),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          // Undo (placeholder)
          IconButton(
            icon: const Icon(Icons.undo, size: 20),
            onPressed: () {},
          ),
          // Export button
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ExportScreen(),
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.secondary,
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: const Text(
                'Export',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // ── Preview ───────────────────────────────────────────────────
          Expanded(
            flex: 5,
            child: Center(
              child: project.clips.isEmpty
                  ? _EmptyPreview()
                  : Container(
                      margin: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.5),
                            blurRadius: 20,
                          ),
                        ],
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: const VideoPreviewWidget(),
                    ),
            ),
          ),

          // ── Playback Controls ─────────────────────────────────────────
          _PlaybackControls(),

          // ── Toolbar ───────────────────────────────────────────────────
          const ToolbarPanel(),

          // ── Active panel ──────────────────────────────────────────────
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: _buildActivePanel(activePanel),
          ),

          // ── Timeline ──────────────────────────────────────────────────
          Expanded(
            flex: 4,
            child: Container(
              color: AppColors.surface,
              child: const TimelineWidget(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivePanel(EditorPanel panel) {
    switch (panel) {
      case EditorPanel.filter:
        return Container(
          key: const ValueKey('filter'),
          color: AppColors.surfaceVariant,
          child: const FilterPanel(),
        );
      case EditorPanel.speed:
        return Container(
          key: const ValueKey('speed'),
          color: AppColors.surfaceVariant,
          child: const SpeedPanel(),
        );
      case EditorPanel.text:
        return Container(
          key: const ValueKey('text'),
          color: AppColors.surfaceVariant,
          child: const TextPanel(),
        );
      case EditorPanel.trim:
        return Container(
          key: const ValueKey('trim'),
          color: AppColors.surfaceVariant,
          child: const TrimPanel(),
        );
      default:
        return const SizedBox.shrink(key: ValueKey('none'));
    }
  }
}

// ── Playback controls bar ─────────────────────────────────────────────────────

class _PlaybackControls extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playback = ref.watch(playbackProvider);
    final notifier = ref.read(playbackProvider.notifier);

    return Container(
      height: 48,
      color: AppColors.background,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Skip back
          IconButton(
            icon: const Icon(Icons.skip_previous_rounded,
                color: AppColors.textSecondary),
            onPressed: () => notifier.seek(Duration.zero),
          ),
          // Rewind 5s
          IconButton(
            icon: const Icon(Icons.replay_5_rounded,
                color: AppColors.textSecondary),
            onPressed: () {
              final pos = playback.position -
                  const Duration(seconds: 5);
              notifier.seek(pos < Duration.zero
                  ? Duration.zero
                  : pos);
            },
          ),
          // Play / Pause
          GestureDetector(
            onTap: notifier.toggle,
            child: Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                gradient: AppColors.primaryGradient,
                shape: BoxShape.circle,
              ),
              child: Icon(
                playback.isPlaying
                    ? Icons.pause_rounded
                    : Icons.play_arrow_rounded,
                color: Colors.white,
                size: 24,
              ),
            ),
          ),
          // Forward 5s
          IconButton(
            icon: const Icon(Icons.forward_5_rounded,
                color: AppColors.textSecondary),
            onPressed: () {
              notifier.seek(
                  playback.position + const Duration(seconds: 5));
            },
          ),
          // Skip to end
          IconButton(
            icon: const Icon(Icons.skip_next_rounded,
                color: AppColors.textSecondary),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

// ── Empty state ───────────────────────────────────────────────────────────────

class _EmptyPreview extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {/* open media picker */},
      child: Container(
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(
            color: AppColors.primary.withOpacity(0.4),
            width: 2,
            style: BorderStyle.solid,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_circle_outline,
                color: AppColors.primary, size: 48),
            SizedBox(height: 12),
            Text(
              'Tap to add videos or photos',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
