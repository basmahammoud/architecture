import 'package:flutter/material.dart';
import 'package:untitled20/presentation/widgets/designs/shapes/shape_type.dart';

class FloatingMenuButtons extends StatefulWidget {
  final bool isMenuOpen;
  final VoidCallback toggleMenu;
  final VoidCallback addText;
  final Function(ShapeType) addShape;
  final VoidCallback addPen;
  final VoidCallback addImage;

  const FloatingMenuButtons({
    super.key,
    required this.isMenuOpen,
    required this.toggleMenu,
    required this.addText,
    required this.addShape,
    required this.addPen,
    required this.addImage,
  });

  @override
  State<FloatingMenuButtons> createState() => _FloatingMenuButtonsState();
}

class _FloatingMenuButtonsState extends State<FloatingMenuButtons>
    with TickerProviderStateMixin {
  bool isShapesMenuOpen = false;
  bool isLinesMenuOpen = false;

  Widget _buildButton({
    required String heroTag,
    required VoidCallback onPressed,
    required IconData icon,
    String? tooltip,
  }) {
    return FloatingActionButton(
      heroTag: heroTag,
      onPressed: onPressed,
      tooltip: tooltip,
      mini: true,
      child: Icon(icon),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.isMenuOpen) ...[
            _buildButton(
              heroTag: "addText",
              onPressed: widget.addText,
              icon: Icons.text_fields,
              tooltip: "إضافة نص",
            ),
            const SizedBox(height: 10),
            _buildButton(
              heroTag: "addPen",
              onPressed: widget.addPen,
              icon: Icons.brush,
              tooltip: "قلم الرسم",
            ),
            const SizedBox(height: 10),
            _buildButton(
              heroTag: "addImage",
              onPressed: widget.addImage,
              icon: Icons.image,
              tooltip: "إضافة صورة",
            ),
            const SizedBox(height: 10),
            _buildButton(
              heroTag: "shapesMenu",
              onPressed: () {
                setState(() {
                  isShapesMenuOpen = !isShapesMenuOpen;
                  if (isShapesMenuOpen) isLinesMenuOpen = false;
                });
              },
              icon: Icons.category,
              tooltip: "أشكال",
            ),
            const SizedBox(height: 10),
            if (isShapesMenuOpen) ...[
              _buildButton(
                heroTag: "addRect",
                onPressed: () => widget.addShape(ShapeType.rectangle),
                icon: Icons.crop_square,
                tooltip: "مستطيل",
              ),
              const SizedBox(height: 10),
              _buildButton(
                heroTag: "addCircle",
                onPressed: () => widget.addShape(ShapeType.circle),
                icon: Icons.circle,
                tooltip: "دائرة",
              ),
              const SizedBox(height: 10),
              _buildButton(
                heroTag: "addOval",
                onPressed: () => widget.addShape(ShapeType.oval),
                icon: Icons.egg,
                tooltip: "بيضاوي",
              ),
              const SizedBox(height: 10),
              _buildButton(
                heroTag: "addTriangle",
                onPressed: () => widget.addShape(ShapeType.triangle),
                icon: Icons.change_history,
                tooltip: "مثلث",
              ),
              const SizedBox(height: 10),
            ],
            _buildButton(
              heroTag: "linesMenu",
              onPressed: () {
                setState(() {
                  isLinesMenuOpen = !isLinesMenuOpen;
                  if (isLinesMenuOpen) isShapesMenuOpen = false;
                });
              },
              icon: Icons.line_weight,
              tooltip: "لاينز",
            ),
            const SizedBox(height: 10),
            if (isLinesMenuOpen) ...[
              _buildButton(
                heroTag: "addHLine",
                onPressed: () => widget.addShape(ShapeType.horizontalLine),
                icon: Icons.horizontal_rule,
                tooltip: "خط أفقي",
              ),
              const SizedBox(height: 10),
              _buildButton(
                heroTag: "addVLine",
                onPressed: () => widget.addShape(ShapeType.verticalLine),
                icon: Icons.more_vert,
                tooltip: "خط عمودي",
              ),
              const SizedBox(height: 10),
              _buildButton(
                heroTag: "addDLine",
                onPressed: () => widget.addShape(ShapeType.diagonalLine),
                icon: Icons.show_chart,
                tooltip: "قطري",
              ),
              const SizedBox(height: 10),
            ],
            _buildButton(
              heroTag: "addTable",
              onPressed: () => widget.addShape(ShapeType.table),
              icon: Icons.table_chart,
              tooltip: "جدول",
            ),
            const SizedBox(height: 10),
          ],
          FloatingActionButton(
            heroTag: "mainFAB",
            onPressed: () {
              widget.toggleMenu();
              setState(() {
                isShapesMenuOpen = false;
                isLinesMenuOpen = false;
              });
            },
            child: Icon(widget.isMenuOpen ? Icons.close : Icons.add),
          ),
        ],
      ),
    );
  }
}
