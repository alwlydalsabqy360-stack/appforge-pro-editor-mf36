import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../providers/editor_provider.dart';

class TrimPanel extends ConsumerStatefulWidget {
  const TrimPanel({super.key});

  @override
  ConsumerState<TrimPanel> createState() => _TrimPanelState();
}

class _TrimPanelState extends ConsumerState<TrimPanel> {
  late RangeValues _range;

  @override
  void initState() {
    super.initState();
    final clip = ref.read(selectedClipProvider);
    _range = clip == null
        ? const RangeValues(0, 1)
        : RangeValues(0, clip.duration.inMilliseconds.toDouble());
  }

  @override
  Widget build(BuildContext context) {
    final clip = ref.watch(selectedClipProvider);
    if (clip == null) {
      return const Center(
        child: Text('Select a clip to trim',
            style: TextStyle(color: AppColors.textHint)),
      );
    }

    final maxMs = clip.duration.inMilliseconds.toDouble();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _fmtMs(_range.start.toInt()),
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Text(
                'Trim',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                _fmtMs(_range.end.toInt()),
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              rangeThumbShape: const RoundRangeSliderThumbShape(
                  enabledThumbRadius: 10),
              activeTrackColor: AppColors.primary,
              inactiveTrackColor: AppColors.surfaceVariant,
              thumbColor: AppColors.primary,
              overlayColor: AppColors.primary.withOpacity(0.2),
            ),
            child: RangeSlider(
              values: _range,
              min: 0,
              max: maxMs,
              onChanged: (v) => setState(() => _range = v),
              onChangeEnd: (v) {
                ref.read(editorProvider.notifier).updateClip(
                      clip.copyWith(
                        trimStart: Duration(
                            milliseconds: v.start.toInt()),
                        trimEnd: Duration(
                            milliseconds:
                                (maxMs - v.end).toInt()),
                      ),
                    );
              },
            ),
          ),
        ],
      ),
    );
  }

  String _fmtMs(int ms) {
    final d = Duration(milliseconds: ms);
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    final m = d.inMinutes.toString().padLeft(2, '0');
    return '$m:$s';
  }
}
