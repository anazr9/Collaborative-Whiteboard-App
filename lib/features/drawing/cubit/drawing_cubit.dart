import 'dart:async';
import 'package:cola_draw/data/services/auth_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cola_draw/data/models/drawn_line.dart';
import 'package:cola_draw/data/repositories/drawing_repository.dart';
import 'package:cola_draw/features/drawing/cubit/drawing_state.dart';
import 'package:flutter/material.dart';

class DrawingCubit extends Cubit<DrawingState> {
  final DrawingRepository _drawingRepository;
  StreamSubscription? _drawingSubscription;
  String? _currentRoomId;
  final AuthService _authService;

  DrawingCubit({
    required DrawingRepository drawingRepository,
    required AuthService authService,
  }) : _drawingRepository = drawingRepository,
       _authService = authService,
       super(const DrawingState());

  void listenToDrawing(String roomId) {
    _currentRoomId = roomId;
    _drawingSubscription?.cancel();
    _drawingSubscription = _drawingRepository
        .getDrawingStream(roomId)
        .listen(
          (lines) {
            emit(state.copyWith(status: DrawingStatus.success, lines: lines));
          },
          onError: (e) {
            emit(state.copyWith(status: DrawingStatus.failure));
          },
        );
  }

  void startDrawing(Offset startPoint) {
    final userId = _authService.currentUser?.uid;
    if (userId == null) return; // Don't allow drawing if not signed in
    final newLine = DrawnLine(
      path: [startPoint],
      color: state.selectedColor,
      width: state.selectedWidth,
      userId: userId,
    );
    emit(state.copyWith(currentLine: newLine));
  }

  void updateDrawing(Offset newPoint) {
    if (state.currentLine == null) return;

    final updatedPath = List<Offset>.from(state.currentLine!.path)
      ..add(newPoint);

    final updatedLine = DrawnLine(
      path: updatedPath,
      color: state.currentLine!.color,
      width: state.currentLine!.width,
      userId: state.currentLine!.userId, // <-- Add this line
    );

    emit(state.copyWith(currentLine: updatedLine));
  }

  void endDrawing() {
    if (state.currentLine == null || _currentRoomId == null) return;

    // Add the finished line to the list and send the update to Firebase
    final allLines = List<DrawnLine>.from(state.lines)..add(state.currentLine!);

    // Optimistically update UI
    emit(state.copyWith(lines: allLines, clearCurrentLine: true));

    // Persist to backend
    _drawingRepository.updateDrawing(_currentRoomId!, allLines);
  }

  void changeColor(Color color) {
    emit(state.copyWith(selectedColor: color));
  }

  void changeStrokeWidth(double width) {
    emit(state.copyWith(selectedWidth: width));
  }

  void undo() {
    final userId = _authService.currentUser?.uid;
    if (state.lines.isEmpty || _currentRoomId == null || userId == null) return;
    final lastUserLineIndex = state.lines.lastIndexWhere(
      (line) => line.userId == userId,
    );
    if (lastUserLineIndex != -1) {
      final updatedLines = List<DrawnLine>.from(state.lines)
        ..removeAt(lastUserLineIndex);
      emit(state.copyWith(lines: updatedLines));
      _drawingRepository.updateDrawing(_currentRoomId!, updatedLines);
    }
  }

  void clearMyDrawings() {
    final userId = _authService.currentUser?.uid;
    if (_currentRoomId == null || userId == null) return;

    // Filter out the lines drawn by the current user
    final updatedLines = state.lines
        .where((line) => line.userId != userId)
        .toList();

    emit(state.copyWith(lines: updatedLines));
    _drawingRepository.updateDrawing(_currentRoomId!, updatedLines);
  }

  void clearCanvas() {
    if (_currentRoomId == null) return;
    emit(state.copyWith(lines: []));
    _drawingRepository.updateDrawing(_currentRoomId!, []);
  }

  @override
  Future<void> close() {
    _drawingSubscription?.cancel();
    return super.close();
  }
}
