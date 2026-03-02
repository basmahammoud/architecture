// import 'package:flutter/material.dart';
//
// import 'drawing_board.dart';
//
// class DraggableDrawingBoard extends StatefulWidget {
//   final VoidCallback onDelete;
//
//   const DraggableDrawingBoard({super.key, required this.onDelete});
//
//   @override
//   State<DraggableDrawingBoard> createState() => _DraggableDrawingBoardState();
// }
//
// class _DraggableDrawingBoardState extends State<DraggableDrawingBoard> {
//   Offset position = const Offset(50, 50);
//   bool isSelected = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return Positioned(
//       left: position.dx,
//       top: position.dy,
//       child: GestureDetector(
//         onPanUpdate: (details) {
//           setState(() {
//             position += details.delta;
//           });
//         },
//         onTap: () {
//           setState(() {
//             isSelected = !isSelected;
//           });
//         },
//         child: Stack(
//           children: [
//             ConstrainedBox(
//               constraints: const BoxConstraints(
//                 maxWidth: 345,
//                 maxHeight: 600,
//               ),
//               child: const DrawingBoard(),
//             ),
//             if (isSelected)
//               Positioned(
//                 right: 0,
//                 top: 0,
//                 child: GestureDetector(
//                   onTap: widget.onDelete,
//                   child: const CircleAvatar(
//                     radius: 12,
//                     backgroundColor: Colors.red,
//                     child: Icon(Icons.close, size: 14, color: Colors.white),
//                   ),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

import '../../../../data/models/designs/drawing_board_data.dart';
import 'drawing_board.dart';

class DraggableDrawingBoard extends StatefulWidget {
  final DrawingBoardModel boardData;
  final VoidCallback onDelete;
  final VoidCallback onUpdate;

  const DraggableDrawingBoard({
    Key? key,
    required this.boardData,
    required this.onDelete,
    required this.onUpdate,
  }) : super(key: key);

  @override
  State<DraggableDrawingBoard> createState() => _DraggableDrawingBoardState();
}

class _DraggableDrawingBoardState extends State<DraggableDrawingBoard> {
  bool isSelected = false;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: widget.boardData.posX,
      top: widget.boardData.posY,
      child: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            widget.boardData.posX += details.delta.dx;
            widget.boardData.posY += details.delta.dy;
          });
          widget.onUpdate();
        },
        onTap: () {
          setState(() => isSelected = !isSelected);
        },
        child: Stack(
          children: [
            ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: widget.boardData.width,
                maxHeight: widget.boardData.height,
              ),
              child: DrawingBoard(
                boardData: widget.boardData,
                onPathsUpdated: widget.onUpdate,
              ),
            ),
            if (isSelected) ...[
              Positioned(
                right: 0,
                top: 0,
                child: GestureDetector(
                  onTap: widget.onDelete,
                  child: const CircleAvatar(
                    radius: 12,
                    backgroundColor: Colors.red,
                    child: Icon(Icons.close, size: 14, color: Colors.white),
                  ),
                ),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: GestureDetector(
                  onPanUpdate: (details) {
                    setState(() {
                      widget.boardData.width += details.delta.dx;
                      widget.boardData.height += details.delta.dy;
                    });
                    widget.onUpdate();
                  },
                  child: const CircleAvatar(
                    radius: 10,
                    backgroundColor: Colors.blue,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
