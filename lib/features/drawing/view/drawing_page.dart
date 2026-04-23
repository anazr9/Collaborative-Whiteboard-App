import 'package:cola_draw/features/drawing/cubit/drawing_cubit.dart';
import 'package:cola_draw/features/drawing/cubit/drawing_state.dart';
import 'package:cola_draw/features/drawing/view/widgets/canvas_painter.dart';
import 'package:cola_draw/features/drawing/view/widgets/color_palette.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DrawingPage extends StatefulWidget {
  final String roomId;
  const DrawingPage({super.key, required this.roomId});

  @override
  State<DrawingPage> createState() => _DrawingPageState();
}

class _DrawingPageState extends State<DrawingPage> {
  @override
  void initState() {
    super.initState();
    // When the page loads, tell the cubit which room to listen to.
    context.read<DrawingCubit>().listenToDrawing(widget.roomId);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<DrawingCubit>();

    return Scaffold(
      body: BlocBuilder<DrawingCubit, DrawingState>(
        builder: (context, state) {
          return Stack(
            children: [
              // Pro-Tip: Pan and Zoom functionality
              InteractiveViewer(
                minScale: 0.1,
                maxScale: 4.0,
                child: GestureDetector(
                  onPanStart: (details) {
                    cubit.startDrawing(details.localPosition);
                  },
                  onPanUpdate: (details) {
                    cubit.updateDrawing(details.localPosition);
                  },
                  onPanEnd: (_) {
                    cubit.endDrawing();
                  },
                  child: CustomPaint(
                    painter: CanvasPainter(
                      lines: state.lines,
                      currentLine: state.currentLine,
                    ),
                    size: Size.infinite,
                  ),
                ),
              ),
              Positioned(
                top: 40,
                left: 16,
                right: 16,
                child: Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8.0,
                      vertical: 4.0,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ColorPalette(
                          selectedColor: state.selectedColor,
                          onColorSelected: cubit.changeColor,
                        ),
                        Row(
                          children: [
                            const Text(
                              'Stroke: ',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Expanded(
                              child: Slider(
                                value: state.selectedWidth,
                                min: 2.0,
                                max: 20.0,
                                onChanged: cubit.changeStrokeWidth,
                                activeColor: state.selectedColor,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 20,
                right: 20,
                child: Column(
                  children: [
                    FloatingActionButton(
                      heroTag: 'undo',
                      onPressed: cubit.undo,
                      child: const Icon(Icons.undo),
                    ),
                    const SizedBox(height: 12),
                    FloatingActionButton(
                      heroTag: 'clear',
                      // Call the new method
                      onPressed: cubit.clearMyDrawings,
                      backgroundColor: Colors.red[400],
                      // Maybe change the icon to reflect the new action
                      child: const Icon(Icons.delete_sweep_outlined),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
