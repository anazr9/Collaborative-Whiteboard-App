import 'package:flutter/material.dart';

class DrawnLine {
  final List<Offset> path;
  final Color color;
  final double width;
  final String userId;

  DrawnLine({
    required this.path,
    required this.color,
    required this.width,
    required this.userId,
  });

  // Factory constructor to create a DrawnLine from a map (Firestore data)
  factory DrawnLine.fromJson(Map<String, dynamic> json) {
    return DrawnLine(
      path: (json['path'] as List)
          .map((point) => Offset(point['dx'], point['dy']))
          .toList(),
      color: Color(json['color']),
      width: json['width'],
      userId: json['userId'] ?? '',
    );
  }

  // Method to convert a DrawnLine instance to a map
  Map<String, dynamic> toJson() {
    return {
      'path': path.map((point) => {'dx': point.dx, 'dy': point.dy}).toList(),
      'color': color.value,
      'width': width,
      'userId': userId,
    };
  }
}
