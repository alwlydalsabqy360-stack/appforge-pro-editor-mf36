import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../models/clip_model.dart';
import '../../providers/editor_provider.dart';

class FilterPanel extends ConsumerWidget {
  const FilterPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedClipProvider);
    if (selected == null) {
      return const _NoClipHint();
    }

    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        itemCount: FilterPreset.presets.length,
        itemBuilder: (_, i) {
          final preset = FilterPreset.presets[i];
          final isActive = selected.filter.name == preset.name;
          return GestureDetector(
            onTap: () {
              ref.read(editorProvider.notifier).updateClip(
                    selected.copyWith(filter: preset),
                  );
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              margin: const EdgeInsets.only(right: 10),
              width: 68,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: isActive
                      ? AppColors.primary
                      : Colors.transparent,
                  width: 2,
                ),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(9),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: preset.previewColors,
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: isActive
                            ? const Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              )
                            : null,
                      ),
                    ),
                  ),
                  Container(
                    height: 24,
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: const BorderRadius.vertical(
                        bottom: Radius.circular(9),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        preset.name,
                        style: TextStyle(
                          color: isActive
                              ? AppColors.primary
                              : AppColors.textSecondary,
                          fontSize: 9,
                          fontWeight: isActive
                              ? FontWeight.w700
                              : FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _NoClipHint extends StatelessWidget {
  const _NoClipHint();
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Select a clip to apply filters',
        style: TextStyle(color: AppColors.textHint, fontSize: 13),
      ),
    );
  }
}
