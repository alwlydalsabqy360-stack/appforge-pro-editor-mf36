import 'dart:io';
import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../models/clip_model.dart';

class ClipTile extends StatelessWidget {
  final ClipModel clip;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const ClipTile({
    super.key,
    required this.clip,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onLongPress: () => _showContextMenu(context),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: clip.isSelected
                ? AppColors.clipSelected
                : Colors.transparent,
            width: 2,
          ),
          boxShadow: clip.isSelected
              ? [
                  BoxShadow(
                    color: AppColors.clipSelected.withOpacity(0.4),
                    blurRadius: 8,
                  )
                ]
              : null,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(7),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Thumbnail
              if (clip.thumbnailPath != null)
                Image.file(
                  File(clip.thumbnailPath!),
                  fit: BoxFit.cover,
                  color: Colors.black.withOpacity(0.1),
                  colorBlendMode: BlendMode.darken,
                )
              else
                Container(
                  color: AppColors.clipColor,
                  child: const Center(
                    child: Icon(
                      Icons.videocam_outlined,
                      color: AppColors.textHint,
                      size: 20,
                    ),
                  ),
                ),

              // Duration label
              Positioned(
                bottom: 2,
                right: 4,
                child: Text(
                  _fmt(clip.effectiveDuration),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    shadows: [
                      Shadow(blurRadius: 4, color: Colors.black87),
                    ],
                  ),
                ),
              ),

              // Speed badge
              if (clip.speed != 1.0)
                Positioned(
                  top: 2,
                  left: 4,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 4, vertical: 1),
                    decoration: BoxDecoration(
                      color: AppColors.secondary,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      '${clip.speed}x',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 8,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),

              // Mute icon
              if (clip.isMuted)
                const Positioned(
                  top: 2,
                  right: 4,
                  child: Icon(
                    Icons.volume_off,
                    color: Colors.white70,
                    size: 10,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _showContextMenu(BuildContext ctx) {
    showModalBottomSheet(
      context: ctx,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.delete_outline,
                  color: Colors.redAccent),
              title: const Text('Delete Clip',
                  style: TextStyle(color: Colors.redAccent)),
              onTap: () {
                Navigator.pop(ctx);
                onDelete();
              },
            ),
          ],
        ),
      ),
    );
  }

  String _fmt(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }
}
