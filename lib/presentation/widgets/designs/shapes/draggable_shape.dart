// import 'package:flutter/material.dart';
// import 'package:untitled20/presentation/widgets/designs/shapes/shape_type.dart';
//
// import 'draggable_shape_state.dart';
//
// class DraggableShape extends StatefulWidget {
//   final ShapeType shapeType;
//   final VoidCallback? onDelete;
//   final VoidCallback? onDuplicate;
//   final bool isLocked;
//   final VoidCallback onLockToggle;
//
//   const DraggableShape({
//     super.key,
//     required this.shapeType,
//     this.onDelete,
//     this.onDuplicate,
//     required this.isLocked,
//     required this.onLockToggle,
//   });
//
//   @override
//   State<DraggableShape> createState() => DraggableShapeState();
// }
import 'package:flutter/material.dart';
import 'package:untitled20/presentation/widgets/designs/shapes/shape_type.dart';

import '../../../../data/models/designs/shape_data.dart';
import 'draggable_shape_state.dart';

class DraggableShape extends StatefulWidget {
  final ShapeType shapeType;
  final VoidCallback? onDelete;
  final VoidCallback? onDuplicate;
  final VoidCallback onLockToggle;
  final ShapeModel shapeData;

  const DraggableShape({
    super.key,
    required this.shapeType,
    this.onDelete,
    this.onDuplicate,
    required this.onLockToggle,
    required this.shapeData,
  });

  @override
  State<DraggableShape> createState() => DraggableShapeState();
}
