import 'package:cola_draw/data/models/drawn_line.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

enum DrawingStatus { initial, loading, success, failure }

class DrawingState extends Equatable {
  final DrawingStatus status;
  final List<DrawnLine> lines;
  final DrawnLine? currentLine;
  final Color selectedColor;
  final double selectedWidth;

  const DrawingState({
    this.status = DrawingStatus.initial,
    this.lines = const [],
    this.currentLine,
    this.selectedColor = Colors.white,
    this.selectedWidth = 5.0,
  });

  DrawingState copyWith({
    DrawingStatus? status,
    List<DrawnLine>? lines,
    DrawnLine? currentLine,
    Color? selectedColor,
    double? selectedWidth,
    bool clearCurrentLine = false,
  }) {
    return DrawingState(
      status: status ?? this.status,
      lines: lines ?? this.lines,
      currentLine: clearCurrentLine ? null : currentLine ?? this.currentLine,
      selectedColor: selectedColor ?? this.selectedColor,
      selectedWidth: selectedWidth ?? this.selectedWidth,
    );
  }

  @override
  List<Object?> get props => [
    status,
    lines,
    currentLine,
    selectedColor,
    selectedWidth,
  ];
}
