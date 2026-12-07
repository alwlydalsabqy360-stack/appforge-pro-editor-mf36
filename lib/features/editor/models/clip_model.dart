import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

enum ClipType { video, image, audio }

class FilterPreset {
  final String name;
  final String ffmpegFilter;
  final List<Color> previewColors;

  const FilterPreset({
    required this.name,
    required this.ffmpegFilter,
    required this.previewColors,
  });

  static const List<FilterPreset> presets = [
    FilterPreset(
      name: 'Normal',
      ffmpegFilter: '',
      previewColors: [Color(0xFFFFFFFF), Color(0xFFE0E0E0)],
    ),
    FilterPreset(
      name: 'Vintage',
      ffmpegFilter: 'curves=vintage,vignette',
      previewColors: [Color(0xFFB0A090), Color(0xFF907060)],
    ),
    FilterPreset(
      name: 'B&W',
      ffmpegFilter: 'colorchannelmixer=.3:.4:.3:0:.3:.4:.3:0:.3:.4:.3',
      previewColors: [Color(0xFFA0A0A0), Color(0xFF606060)],
    ),
    FilterPreset(
      name: 'Warm',
      ffmpegFilter: 'curves=r=\'0/0 0.5/0.6 1/1\':g=\'0/0 0.5/0.5 1/0.9\'',
      previewColors: [Color(0xFFFF9966), Color(0xFFFF5E62)],
    ),
    FilterPreset(
      name: 'Cool',
      ffmpegFilter: 'curves=b=\'0/0 0.5/0.6 1/1\':r=\'0/0 0.5/0.4 1/0.8\'',
      previewColors: [Color(0xFF667EEA), Color(0xFF764BA2)],
    ),
    FilterPreset(
      name: 'Fresh',
      ffmpegFilter: 'eq=saturation=1.4:contrast=1.1:brightness=0.05',
      previewColors: [Color(0xFF43E97B), Color(0xFF38F9D7)],
    ),
    FilterPreset(
      name: 'Neon',
      ffmpegFilter: 'eq=saturation=2.0:contrast=1.3,hue=h=20',
      previewColors: [Color(0xFFF093FB), Color(0xFFF5576C)],
    ),
    FilterPreset(
      name: 'Ocean',
      ffmpegFilter: 'curves=b=\'0/0.1 1/1\':r=\'0/0 1/0.7\'',
      previewColors: [Color(0xFF4FACFE), Color(0xFF00F2FE)],
    ),
  ];
}

class ClipModel {
  final String id;
  final String filePath;
  final ClipType type;
  Duration startTime;        // position on timeline
  Duration duration;
  Duration trimStart;        // trim from beginning of source
  Duration trimEnd;          // trim from end of source
  double speed;              // 0.25 – 4.0
  double volume;             // 0.0 – 1.0
  double brightness;         // -1.0 – 1.0
  double contrast;           // 0.0 – 2.0
  double saturation;         // 0.0 – 2.0
  FilterPreset filter;
  bool isMuted;
  bool isSelected;
  String? thumbnailPath;

  ClipModel({
    String? id,
    required this.filePath,
    this.type = ClipType.video,
    this.startTime = Duration.zero,
    required this.duration,
    this.trimStart = Duration.zero,
    this.trimEnd = Duration.zero,
    this.speed = 1.0,
    this.volume = 1.0,
    this.brightness = 0.0,
    this.contrast = 1.0,
    this.saturation = 1.0,
    FilterPreset? filter,
    this.isMuted = false,
    this.isSelected = false,
    this.thumbnailPath,
  }) : id = id ?? const Uuid().v4(),
       filter = filter ?? FilterPreset.presets.first;

  // Effective duration considering speed
  Duration get effectiveDuration {
    final raw = duration - trimStart - trimEnd;
    return Duration(
      microseconds: (raw.inMicroseconds / speed).round(),
    );
  }

  ClipModel copyWith({
    String? filePath,
    ClipType? type,
    Duration? startTime,
    Duration? duration,
    Duration? trimStart,
    Duration? trimEnd,
    double? speed,
    double? volume,
    double? brightness,
    double? contrast,
    double? saturation,
    FilterPreset? filter,
    bool? isMuted,
    bool? isSelected,
    String? thumbnailPath,
  }) {
    return ClipModel(
      id: id,
      filePath: filePath ?? this.filePath,
      type: type ?? this.type,
      startTime: startTime ?? this.startTime,
      duration: duration ?? this.duration,
      trimStart: trimStart ?? this.trimStart,
      trimEnd: trimEnd ?? this.trimEnd,
      speed: speed ?? this.speed,
      volume: volume ?? this.volume,
      brightness: brightness ?? this.brightness,
      contrast: contrast ?? this.contrast,
      saturation: saturation ?? this.saturation,
      filter: filter ?? this.filter,
      isMuted: isMuted ?? this.isMuted,
      isSelected: isSelected ?? this.isSelected,
      thumbnailPath: thumbnailPath ?? this.thumbnailPath,
    );
  }
}