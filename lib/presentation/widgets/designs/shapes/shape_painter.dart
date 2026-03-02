import 'package:flutter/material.dart';
import 'package:untitled20/presentation/widgets/designs/shapes/shape_type.dart';

class ShapePainter extends CustomPainter {
  final ShapeType shapeType;
  final Color fillColor;
  final Color borderColor;
  final double borderWidth;
  final bool fillShape;
  final List<Offset>? points; // ⬅️ قائمة النقاط (اختياري)

  ShapePainter({
    required this.shapeType,
    required this.fillColor,
    required this.borderColor,
    required this.borderWidth,
    required this.fillShape,
    this.points, // ⬅️ نمررها عند القلم
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = fillShape ? PaintingStyle.fill : PaintingStyle.stroke
      ..color = fillColor
      ..strokeWidth = borderWidth;

    final borderPaint = Paint()
      ..style = PaintingStyle.stroke
      ..color = borderColor
      ..strokeWidth = borderWidth;

    switch (shapeType) {
      case ShapeType.rectangle:
        canvas.drawRect(Offset.zero & size, paint);
        if (!fillShape) canvas.drawRect(Offset.zero & size, borderPaint);
        break;

      case ShapeType.circle:
        double radius = size.shortestSide / 2;
        canvas.drawCircle(size.center(Offset.zero), radius, paint);
        if (!fillShape)
          canvas.drawCircle(size.center(Offset.zero), radius, borderPaint);
        break;

      case ShapeType.oval:
        canvas.drawOval(Offset.zero & size, paint);
        if (!fillShape) canvas.drawOval(Offset.zero & size, borderPaint);
        break;

      case ShapeType.triangle:
        final path = Path();
        path.moveTo(size.width / 2, 0);
        path.lineTo(size.width, size.height);
        path.lineTo(0, size.height);
        path.close();

        canvas.drawPath(path, paint);
        if (!fillShape) canvas.drawPath(path, borderPaint);
        break;

      case ShapeType.horizontalLine:
        _drawLine(canvas, size, isHorizontal: true);
        break;

      case ShapeType.verticalLine:
        _drawLine(canvas, size, isHorizontal: false);
        break;

      case ShapeType.diagonalLine:
        _drawDiagonalLine(canvas, size);
        break;

      case ShapeType.table:
        _drawTable(canvas, size);
        break;

      case ShapeType.pen:
        _drawPen(canvas);
        break;
    }
  }

  void _drawLine(Canvas canvas, Size size, {required bool isHorizontal}) {
    final linePaint = Paint()
      ..color = borderColor
      ..strokeWidth = borderWidth
      ..style = PaintingStyle.stroke;

    if (isHorizontal) {
      canvas.drawLine(
        Offset(0, size.height / 2),
        Offset(size.width, size.height / 2),
        linePaint,
      );
    } else {
      canvas.drawLine(
        Offset(size.width / 2, 0),
        Offset(size.width / 2, size.height),
        linePaint,
      );
    }
  }

  void _drawDiagonalLine(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..color = borderColor
      ..strokeWidth = borderWidth
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      Offset(0, 0),
      Offset(size.width, size.height),
      linePaint,
    );
  }

  void _drawTable(Canvas canvas, Size size) {
    int rows = 4;
    int columns = 3;
    double cellWidth = size.width / columns;
    double cellHeight = size.height / rows;

    final borderPaint = Paint()
      ..style = PaintingStyle.stroke
      ..color = borderColor
      ..strokeWidth = borderWidth;

    final fillPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = fillColor;

    for (int i = 0; i < rows; i++) {
      for (int j = 0; j < columns; j++) {
        Rect cellRect = Rect.fromLTWH(
          j * cellWidth,
          i * cellHeight,
          cellWidth,
          cellHeight,
        );

        if (fillShape) {
          canvas.drawRect(cellRect, fillPaint);
        }

        canvas.drawRect(cellRect, borderPaint);
      }
    }
  }

  void _drawPen(Canvas canvas) {
    if (points == null || points!.length < 2) return;

    final penPaint = Paint()
      ..color = borderColor
      ..strokeWidth = borderWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < points!.length - 1; i++) {
      if (points![i] != null && points![i + 1] != null) {
        canvas.drawLine(points![i], points![i + 1], penPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
