import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/ffmpeg_utils.dart';
import '../providers/editor_provider.dart';

enum ExportQuality { low, medium, high, ultra }

class ExportScreen extends ConsumerStatefulWidget {
  const ExportScreen({super.key});

  @override
  ConsumerState<ExportScreen> createState() => _ExportScreenState();
}

class _ExportScreenState extends ConsumerState<ExportScreen> {
  ExportQuality _quality = ExportQuality.high;
  bool _exporting = false;
  double _progress = 0;
  String? _outputPath;

  @override
  Widget build(BuildContext context) {
    final project = ref.watch(editorProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Export')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Quality selector ─────────────────────────────────────
            const Text(
              'Quality',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: ExportQuality.values.map((q) {
                final labels = {
                  ExportQuality.low:   '480p',
                  ExportQuality.medium: '720p',
                  ExportQuality.high:  '1080p',
                  ExportQuality.ultra: '4K',
                };
                final isActive = _quality == q;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _quality = q),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: isActive
                            ? AppColors.primary
                            : AppColors.card,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isActive
                              ? AppColors.primary
                              : AppColors.surfaceVariant,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          labels[q]!,
                          style: TextStyle(
                            color: isActive
                                ? Colors.white
                                : AppColors.textSecondary,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 24),

            // ── Info cards ───────────────────────────────────────────
            _InfoRow(
              label: 'Duration',
              value: _fmt(project.totalDuration),
            ),
            _InfoRow(
              label: 'Clips',
              value: '${project.clips.length}',
            ),
            _InfoRow(
              label: 'Aspect ratio',
              value: project.aspectRatio.label,
            ),

            const Spacer(),

            // ── Progress ─────────────────────────────────────────────
            if (_exporting) ...[
              LinearProgressIndicator(
                value: _progress,
                backgroundColor: AppColors.surfaceVariant,
                color: AppColors.primary,
              ),
              const SizedBox(height: 8),
              Center(
                child: Text(
                  'Exporting... ${(_progress * 100).toInt()}%',
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],

            // ── Success ──────────────────────────────────────────────
            if (_outputPath != null) ...[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.accent.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.accent),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.check_circle,
                        color: AppColors.accent),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Saved to: $_outputPath',
                        style: const TextStyle(
                          color: AppColors.accent,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],

            // ── Export Button ────────────────────────────────────────
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _exporting ? null : () => _export(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.secondary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: _exporting
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text(
                        'Export Video',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Future<void> _export(BuildContext ctx) async {
    setState(() {
      _exporting = true;
      _progress = 0;
      _outputPath = null;
    });

    final dir = await getExternalStorageDirectory() ??
        await getApplicationDocumentsDirectory();

    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final output =
        '${dir.path}/proeditor_$timestamp.mp4';

    final project = ref.read(editorProvider);
    final result = await FFmpegUtils.exportProject(
      project: project,
      outputPath: output,
      onProgress: (p) => setState(() => _progress = p),
    );

    setState(() {
      _exporting = false;
      _outputPath = result;
    });
  }

  String _fmt(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(color: AppColors.textHint)),
          Text(value,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
              )),
        ],
      ),
    );
  }
}
