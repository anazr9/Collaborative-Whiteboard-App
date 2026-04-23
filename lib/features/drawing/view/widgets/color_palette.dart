import 'package:flutter/material.dart';

class ColorPalette extends StatelessWidget {
  final ValueChanged<Color> onColorSelected;
  final Color selectedColor;

  const ColorPalette({
    super.key,
    required this.onColorSelected,
    required this.selectedColor,
  });

  @override
  Widget build(BuildContext context) {
    const colors = [
      Colors.white,
      Colors.red,
      Colors.orange,
      Colors.yellow,
      Colors.green,
      Colors.blue,
      Colors.indigo,
      Colors.purple,
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: colors
          .map((color) => _buildColorChoice(context, color))
          .toList(),
    );
  }

  Widget _buildColorChoice(BuildContext context, Color color) {
    final isSelected = color == selectedColor;
    return GestureDetector(
      onTap: () => onColorSelected(color),
      child: Container(
        height: 30,
        width: 30,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected
                ? Theme.of(context).colorScheme.secondary
                : Colors.grey,
            width: isSelected ? 3 : 1,
          ),
        ),
      ),
    );
  }
}
