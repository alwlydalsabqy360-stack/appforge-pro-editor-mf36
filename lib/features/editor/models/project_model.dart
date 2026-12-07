import 'package:uuid/uuid.dart';
import 'clip_model.dart';
import 'text_overlay_model.dart';
import 'audio_model.dart';

enum AspectRatio { ratio9x16, ratio16x9, ratio1x1, ratio4x5 }

extension AspectRatioExt on AspectRatio {
  double get value {
    switch (this) {
      case AspectRatio.ratio9x16:  return 9 / 16;
      case AspectRatio.ratio16x9:  return 16 / 9;
      case AspectRatio.ratio1x1:   return 1.0;
      case AspectRatio.ratio4x5:   return 4 / 5;
    }
  }

  String get label {
    switch (this) {
      case AspectRatio.ratio9x16:  return '9:16';
      case AspectRatio.ratio16x9:  return '16:9';
      case AspectRatio.ratio1x1:   return '1:1';
      case AspectRatio.ratio4x5:   return '4:5';
    }
  }
}

class ProjectModel {
  final String id;
  String name;
  List<ClipModel> clips;
  List<TextOverlayModel> textOverlays;
  List<AudioModel> audioTracks;
  AspectRatio aspectRatio;
  DateTime createdAt;
  DateTime updatedAt;
  String? thumbnailPath;

  ProjectModel({
    String? id,
    this.name = 'New Project',
    List<ClipModel>? clips,
    List<TextOverlayModel>? textOverlays,
    List<AudioModel>? audioTracks,
    this.aspectRatio = AspectRatio.ratio9x16,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.thumbnailPath,
  })  : id = id ?? const Uuid().v4(),
        clips = clips ?? [],
        textOverlays = textOverlays ?? [],
        audioTracks = audioTracks ?? [],
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  Duration get totalDuration {
    if (clips.isEmpty) return Duration.zero;
    Duration max = Duration.zero;
    for (final clip in clips) {
      final end = clip.startTime + clip.effectiveDuration;
      if (end > max) max = end;
    }
    return max;
  }

  ProjectModel copyWith({
    String? name,
    List<ClipModel>? clips,
    List<TextOverlayModel>? textOverlays,
    List<AudioModel>? audioTracks,
    AspectRatio? aspectRatio,
    String? thumbnailPath,
  }) {
    return ProjectModel(
      id: id,
      name: name ?? this.name,
      clips: clips ?? this.clips,
      textOverlays: textOverlays ?? this.textOverlays,
      audioTracks: audioTracks ?? this.audioTracks,
      aspectRatio: aspectRatio ?? this.aspectRatio,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
      thumbnailPath: thumbnailPath ?? this.thumbnailPath,
    );
  }
}
