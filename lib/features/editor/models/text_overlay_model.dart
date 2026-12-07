import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

enum TextAnimation {
  none,
  fadeIn,
  slideUp,
  slideDown,
  slideLeft,
  slideRight,
  bounce,
  typewriter,
  zoom,
}

class TextOverlayModel {
  final String id;
  String text;
  Offset position;      // 0.0 – 1.0 normalized
  double fontSize;
  Color textColor;
  Color backgroundColor;
  String fontFamily;
  FontWeight fontWeight;
  TextAnimation animation;
  Duration startTime;
  Duration duration;
  double opacity;
  bool hasShadow;
  bool hasBackground;
  double rotation;

  TextOverlayModel({
    String? id,
    this.text = 'Text',
    this.position = const Offset(0.5, 0.5),
    this.fontSize = 24,
    this.textColor = Colors.white,
    this.backgroundColor = Colors.black54,
    this.fontFamily = 'Poppins',
    this.fontWeight = FontWeight.w600,
    this.animation = TextAnimation.fadeIn,
    this.startTime = Duration.zero,
    this.duration = const Duration(seconds: 3),
    this.opacity = 1.0,
    this.hasShadow = true,
    this.hasBackground = false,
    this.rotation = 0.0,
  }) : id = id ?? const Uuid().v4();

  TextOverlayModel copyWith({
    String? text,
    Offset? position,
    double? fontSize,
    Color? textColor,
    Color? backgroundColor,
    String? fontFamily,
    FontWeight? fontWeight,
    TextAnimation? animation,
    Duration? startTime,
    Duration? duration,
    double? opacity,
    bool? hasShadow,
    bool? hasBackground,
    double? rotation,
  }) {
    return TextOverlayModel(
      id: id,
      text: text ?? this.text,
      position: position ?? this.position,
      fontSize: fontSize ?? this.fontSize,
      textColor: textColor ?? this.textColor,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      fontFamily: fontFamily ?? this.fontFamily,
      fontWeight: fontWeight ?? this.fontWeight,
      animation: animation ?? this.animation,
      startTime: startTime ?? this.startTime,
      duration: duration ?? this.duration,
      opacity: opacity ?? this.opacity,
      hasShadow: hasShadow ?? this.hasShadow,
      hasBackground: hasBackground ?? this.hasBackground,
      rotation: rotation ?? this.rotation,
    );
  }
}
