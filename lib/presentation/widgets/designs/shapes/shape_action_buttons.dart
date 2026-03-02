// import 'package:flutter/material.dart';
//
// class ShapeActionButtons extends StatelessWidget {
//   final Offset position;
//   final VoidCallback? onDelete;
//   final VoidCallback? onEdit;
//
//   const ShapeActionButtons({
//     super.key,
//     required this.position,
//     this.onDelete,
//     this.onEdit,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Positioned(
//       top: 8,
//       left: 8,
//       right: 8,
//       child: Container(
//         height: 45.0,
//         padding: EdgeInsets.symmetric(horizontal: 8.0),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(20),
//         ),
//         clipBehavior: Clip.hardEdge,
//         child: SingleChildScrollView(
//           scrollDirection: Axis.horizontal,
//           child: Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               buildIconButton(Icons.lock, () => print("تم القفل ✅")),
//               buildIconButton(Icons.comment, () => print("تعليق ✅")),
//               buildIconButton(Icons.edit, onEdit ?? () {}),
//               buildIconButton(Icons.delete, onDelete ?? () {}),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget buildIconButton(IconData icon, VoidCallback onPressed) {
//     return IconButton(
//       onPressed: onPressed,
//       icon: Icon(icon, size: 18, color: Colors.black87),
//       padding: EdgeInsets.zero,
//       constraints: BoxConstraints(),
//     );
//   }
// }
import 'package:flutter/material.dart';

class ShapeActionButtons extends StatelessWidget {
  final Offset position;
  final VoidCallback? onDelete;
  final VoidCallback? onEdit;
  final VoidCallback? onDuplicate;
  final bool isLocked;
  final VoidCallback onLockToggle;

  const ShapeActionButtons({
    super.key,
    required this.position,
    this.onDelete,
    this.onEdit,
    this.onDuplicate,
    required this.isLocked,
    required this.onLockToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 8,
      left: 8,
      right: 8,
      child: Container(
        height: 45.0,
        padding: EdgeInsets.symmetric(horizontal: 8.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        clipBehavior: Clip.hardEdge,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              buildIconButton(
                isLocked ? Icons.lock : Icons.lock_open,
                onLockToggle,
              ),
              buildIconButton(Icons.comment, () => print("تعليق ✅")),
              buildIconButton(Icons.edit, onEdit ?? () {}),
              buildIconButton(Icons.copy, onDuplicate ?? () {}),
              buildIconButton(Icons.delete, onDelete ?? () {}),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildIconButton(IconData icon, VoidCallback onPressed) {
    return IconButton(
      onPressed: onPressed,
      icon: Icon(icon, size: 18, color: Colors.black87),
      padding: EdgeInsets.zero,
      constraints: BoxConstraints(),
    );
  }
}
