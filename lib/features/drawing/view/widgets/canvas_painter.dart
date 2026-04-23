import 'package:cola_draw/data/models/drawn_line.dart';
import 'package:flutter/material.dart';

class CanvasPainter extends CustomPainter {
  final List<DrawnLine> lines;
  final DrawnLine? currentLine;

  CanvasPainter({required this.lines, this.currentLine});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Draw all the completed lines
    for (final line in lines) {
      paint
        ..color = line.color
        ..strokeWidth = line.width;

      for (int i = 0; i < line.path.length - 1; i++) {
        canvas.drawLine(line.path[i], line.path[i + 1], paint);
      }
    }

    // Draw the line that is currently being drawn
    if (currentLine != null) {
      paint
        ..color = currentLine!.color
        ..strokeWidth = currentLine!.width;
      for (int i = 0; i < currentLine!.path.length - 1; i++) {
        canvas.drawLine(currentLine!.path[i], currentLine!.path[i + 1], paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CanvasPainter oldDelegate) {
    // Repaint if the list of lines or the current line has changed
    return lines != oldDelegate.lines || currentLine != oldDelegate.currentLine;
  }
}
