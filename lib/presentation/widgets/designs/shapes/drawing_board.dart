// import 'package:flutter/material.dart';
//
// class DrawingBoard extends StatefulWidget {
//   const DrawingBoard({Key? key}) : super(key: key);
//
//   @override
//   _DrawingBoardState createState() => _DrawingBoardState();
// }
//
// class _DrawingBoardState extends State<DrawingBoard> {
//   List<Offset?> points = [];
//   Offset? currentPosition;
//
//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         GestureDetector(
//           onPanStart: (details) {
//             setState(() {
//               RenderBox renderBox = context.findRenderObject() as RenderBox;
//               points.add(renderBox.globalToLocal(details.globalPosition));
//               currentPosition = renderBox.globalToLocal(details.globalPosition);
//             });
//           },
//           onPanUpdate: (details) {
//             setState(() {
//               RenderBox renderBox = context.findRenderObject() as RenderBox;
//               points.add(renderBox.globalToLocal(details.globalPosition));
//               currentPosition = renderBox.globalToLocal(details.globalPosition);
//             });
//           },
//           onPanEnd: (details) {
//             setState(() {
//               points.add(null);
//               currentPosition = null;
//             });
//           },
//           child: CustomPaint(
//             painter: _DrawingPainter(points),
//             size: Size.infinite,
//           ),
//         ),
//         if (currentPosition != null)
//           Positioned(
//             left: currentPosition!.dx - 15,
//             top: currentPosition!.dy - 15,
//             child: const Icon(
//               Icons.edit,
//               size: 30,
//               color: Colors.black,
//             ),
//           ),
//       ],
//     );
//   }
//
//   void clear() {
//     setState(() {
//       points.clear();
//       currentPosition = null;
//     });
//   }
// }
//
// class _DrawingPainter extends CustomPainter {
//   final List<Offset?> points;
//
//   _DrawingPainter(this.points);
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     Paint paint = Paint()
//       ..color = Colors.black
//       ..strokeWidth = 4.0
//       ..strokeCap = StrokeCap.round;
//
//     for (int i = 0; i < points.length - 1; i++) {
//       if (points[i] != null && points[i + 1] != null) {
//         canvas.drawLine(points[i]!, points[i + 1]!, paint);
//       }
//     }
//   }
//
//   @override
//   bool shouldRepaint(covariant _DrawingPainter oldDelegate) {
//     return oldDelegate.points != points;
//   }
// }
import 'package:flutter/material.dart';

import '../../../../data/models/designs/drawing_board_data.dart';

class DrawingBoard extends StatefulWidget {
  final DrawingBoardModel boardData;
  final VoidCallback onPathsUpdated;

  const DrawingBoard({
    Key? key,
    required this.boardData,
    required this.onPathsUpdated,
  }) : super(key: key);

  @override
  State<DrawingBoard> createState() => _DrawingBoardState();
}

class _DrawingBoardState extends State<DrawingBoard> {
  DrawingPath? _currentPath;
  Offset? _currentPosition;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanStart: (details) {
        setState(() {
          _currentPath = DrawingPath(
            points: [details.localPosition],
            color: Colors.black,
            strokeWidth: 3.0,
          );
          widget.boardData.paths.add(_currentPath!);
          _currentPosition = details.localPosition;
        });
      },
      onPanUpdate: (details) {
        setState(() {
          _currentPath?.points.add(details.localPosition);
          _currentPosition = details.localPosition;
        });
      },
      onPanEnd: (details) {
        setState(() {
          _currentPath = null;
          _currentPosition = null;
        });
        widget.onPathsUpdated();
      },
      child: Stack(
        children: [
          CustomPaint(
            size: Size(widget.boardData.width, widget.boardData.height),
            painter: _DrawingPainter(widget.boardData.paths),
          ),
          if (_currentPosition != null)
            Positioned(
              left: _currentPosition!.dx - 15,
              top: _currentPosition!.dy - 15,
              child: const Icon(
                Icons.edit,
                size: 30,
                color: Colors.black,
              ),
            ),
        ],
      ),
    );
  }

  void clear() {
    setState(() {
      widget.boardData.paths.clear();
      _currentPath = null;
      _currentPosition = null;
    });
    widget.onPathsUpdated();
  }
}

class _DrawingPainter extends CustomPainter {
  final List<DrawingPath> paths;

  _DrawingPainter(this.paths);

  @override
  void paint(Canvas canvas, Size size) {
    for (final path in paths) {
      final paint = Paint()
        ..color = path.color
        ..strokeWidth = path.strokeWidth
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke;

      for (int i = 0; i < path.points.length - 1; i++) {
        canvas.drawLine(path.points[i], path.points[i + 1], paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
