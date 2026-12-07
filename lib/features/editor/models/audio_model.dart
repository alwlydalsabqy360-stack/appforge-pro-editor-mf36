import 'package:uuid/uuid.dart';

class AudioModel {
  final String id;
  final String filePath;
  final String name;
  Duration startTime;
  Duration duration;
  double volume;
  bool isFadeIn;
  bool isFadeOut;
  bool isLoop;

  AudioModel({
    String? id,
    required this.filePath,
    required this.name,
    this.startTime = Duration.zero,
    required this.duration,
    this.volume = 1.0,
    this.isFadeIn = false,
    this.isFadeOut = false,
    this.isLoop = false,
  }) : id = id ?? const Uuid().v4();

  AudioModel copyWith({
    String? filePath,
    String? name,
    Duration? startTime,
    Duration? duration,
    double? volume,
    bool? isFadeIn,
    bool? isFadeOut,
    bool? isLoop,
  }) {
    return AudioModel(
      id: id,
      filePath: filePath ?? this.filePath,
      name: name ?? this.name,
      startTime: startTime ?? this.startTime,
      duration: duration ?? this.duration,
      volume: volume ?? this.volume,
      isFadeIn: isFadeIn ?? this.isFadeIn,
      isFadeOut: isFadeOut ?? this.isFadeOut,
      isLoop: isLoop ?? this.isLoop,
    );
  }
}
