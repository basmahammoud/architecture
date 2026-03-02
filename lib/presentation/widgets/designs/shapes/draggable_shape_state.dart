// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:untitled20/presentation/widgets/designs/shapes/shape_action_buttons.dart';
// import 'package:untitled20/presentation/widgets/designs/shapes/shape_editor_sheet.dart';
// import 'package:untitled20/presentation/widgets/designs/shapes/shape_painter.dart';
//
// import 'draggable_shape.dart';
//
// class DraggableShapeState extends State<DraggableShape> {
//   Offset position = const Offset(100, 100);
//   double width = 150.w;
//   double height = 100.h;
//   Color fillColor = Colors.blue;
//   Color borderColor = Colors.yellow;
//   double borderWidth = 3.0;
//   bool fillShape = true;
//   bool isDragging = false;
//   Offset dragStartPosition = Offset.zero;
//   Offset dragStartOffset = Offset.zero;
//   bool showActionButtons = false;
//   bool showResizeHandle = false;
//
//   bool isLocked = false;
//
//   Offset _clampPosition(Offset newPosition) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//     return Offset(
//       newPosition.dx.clamp(0, screenWidth - width),
//       newPosition.dy.clamp(0, screenHeight - height),
//     );
//   }
//
//   void showShapeEditor() {
//     showModalBottomSheet(
//       context: context,
//       builder: (_) {
//         return ShapeEditorSheet(
//           fillColor: fillColor,
//           borderColor: borderColor,
//           borderWidth: borderWidth,
//           fillShape: fillShape,
//           onUpdate: (newFill, newBorder, newWidth, newFillShape) {
//             setState(() {
//               fillColor = newFill;
//               borderColor = newBorder;
//               borderWidth = newWidth;
//               fillShape = newFillShape;
//             });
//           },
//         );
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Positioned(
//       left: position.dx,
//       top: position.dy,
//       child: Stack(
//         clipBehavior: Clip.none,
//         children: [
//           GestureDetector(
//             behavior: HitTestBehavior.translucent,
//             onPanStart: (details) {
//               if (!isLocked) {
//                 setState(() {
//                   isDragging = true;
//                   dragStartPosition = details.globalPosition;
//                   dragStartOffset = position;
//                   showResizeHandle = false;
//                 });
//               }
//             },
//             onPanUpdate: (details) {
//               if (!isLocked) {
//                 final newPosition = dragStartOffset +
//                     (details.globalPosition - dragStartPosition);
//                 setState(() => position = _clampPosition(newPosition));
//               }
//             },
//             onPanEnd: (_) => setState(() => isDragging = false),
//             onTap: () => setState(() {
//               showActionButtons = !showActionButtons;
//               showResizeHandle = showActionButtons;
//             }),
//             child: MouseRegion(
//               onEnter: (_) => setState(() => showResizeHandle = true),
//               onExit: (_) => setState(() => showResizeHandle = false),
//               child: Container(
//                 width: width,
//                 height: height,
//                 child: Stack(
//                   children: [
//                     CustomPaint(
//                       painter: ShapePainter(
//                         shapeType: widget.shapeType,
//                         fillColor: fillColor,
//                         borderColor: borderColor,
//                         borderWidth: borderWidth,
//                         fillShape: fillShape,
//                       ),
//                       child: Container(),
//                     ),
//                     if (showActionButtons)
//                       ShapeActionButtons(
//                         position: position,
//                         onDelete: widget.onDelete,
//                         onEdit: showShapeEditor,
//                         onDuplicate: widget.onDuplicate,
//                         isLocked: isLocked,
//                         onLockToggle: () {
//                           setState(() {
//                             isLocked = !isLocked;
//                             widget.onLockToggle(); // Call the toggle in parent
//                           });
//                         },
//                       ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           if (!isDragging && showResizeHandle)
//             Positioned(
//               right: -10.w,
//               bottom: -10.h,
//               child: GestureDetector(
//                 onPanUpdate: (details) {
//                   if (!isLocked) {
//                     setState(() {
//                       width = (width + details.delta.dx).clamp(50.0, 400.0);
//                       height = (height + details.delta.dy).clamp(50.0, 300.0);
//                       position = _clampPosition(position);
//                     });
//                   }
//                 },
//                 child: MouseRegion(
//                   cursor: SystemMouseCursors.resizeDownRight,
//                   child: Container(
//                     width: 24.w,
//                     height: 24.h,
//                     decoration: BoxDecoration(
//                       color: Colors.grey.withOpacity(0.7),
//                       shape: BoxShape.circle,
//                       border: Border.all(color: Colors.white, width: 2),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:untitled20/presentation/widgets/designs/shapes/shape_action_buttons.dart';
import 'package:untitled20/presentation/widgets/designs/shapes/shape_editor_sheet.dart';
import 'package:untitled20/presentation/widgets/designs/shapes/shape_painter.dart';

import 'draggable_shape.dart';

class DraggableShapeState extends State<DraggableShape> {
  bool isDragging = false;
  Offset dragStartPosition = Offset.zero;
  Offset dragStartOffset = Offset.zero;
  bool showActionButtons = false;
  bool showResizeHandle = false;

  Offset _clampPosition(Offset newPosition) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Offset(
      newPosition.dx.clamp(0, screenWidth - widget.shapeData.width),
      newPosition.dy.clamp(0, screenHeight - widget.shapeData.height),
    );
  }

  void showShapeEditor() {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return ShapeEditorSheet(
          fillColor: Color(widget.shapeData.fillColor),
          borderColor: Color(widget.shapeData.borderColor),
          borderWidth: widget.shapeData.borderWidth,
          fillShape: widget.shapeData.fillShape,
          onUpdate: (newFill, newBorder, newWidth, newFillShape) {
            setState(() {
              widget.shapeData.fillColor = newFill.value;
              widget.shapeData.borderColor = newBorder.value;
              widget.shapeData.borderWidth = newWidth;
              widget.shapeData.fillShape = newFillShape;
            });
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: widget.shapeData.posX,
      top: widget.shapeData.posY,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          GestureDetector(
            behavior: HitTestBehavior.translucent,
            onPanStart: (details) {
              if (!widget.shapeData.isLocked) {
                setState(() {
                  isDragging = true;
                  dragStartPosition = details.globalPosition;
                  dragStartOffset =
                      Offset(widget.shapeData.posX, widget.shapeData.posY);
                  showResizeHandle = false;
                });
              }
            },
            onPanUpdate: (details) {
              if (!widget.shapeData.isLocked) {
                final newPosition = dragStartOffset +
                    (details.globalPosition - dragStartPosition);
                final clamped = _clampPosition(newPosition);
                setState(() {
                  widget.shapeData.posX = clamped.dx;
                  widget.shapeData.posY = clamped.dy;
                });
              }
            },
            onPanEnd: (_) => setState(() => isDragging = false),
            onTap: () => setState(() {
              showActionButtons = !showActionButtons;
              showResizeHandle = showActionButtons;
            }),
            child: MouseRegion(
              onEnter: (_) => setState(() => showResizeHandle = true),
              onExit: (_) => setState(() => showResizeHandle = false),
              child: Container(
                width: widget.shapeData.width,
                height: widget.shapeData.height,
                child: Stack(
                  children: [
                    CustomPaint(
                      painter: ShapePainter(
                        shapeType: widget.shapeType,
                        fillColor: Color(widget.shapeData.fillColor),
                        borderColor: Color(widget.shapeData.borderColor),
                        borderWidth: widget.shapeData.borderWidth,
                        fillShape: widget.shapeData.fillShape,
                      ),
                      child: Container(),
                    ),
                    if (showActionButtons)
                      ShapeActionButtons(
                        position: Offset(
                            widget.shapeData.posX, widget.shapeData.posY),
                        onDelete: widget.onDelete,
                        onEdit: showShapeEditor,
                        onDuplicate: widget.onDuplicate,
                        isLocked: widget.shapeData.isLocked,
                        onLockToggle: () {
                          setState(() {
                            widget.onLockToggle();
                          });
                        },
                      ),
                  ],
                ),
              ),
            ),
          ),
          if (!isDragging && showResizeHandle)
            Positioned(
              right: -10.w,
              bottom: -10.h,
              child: GestureDetector(
                onPanUpdate: (details) {
                  if (!widget.shapeData.isLocked) {
                    setState(() {
                      widget.shapeData.width =
                          (widget.shapeData.width + details.delta.dx)
                              .clamp(50.0, 400.0);
                      widget.shapeData.height =
                          (widget.shapeData.height + details.delta.dy)
                              .clamp(50.0, 300.0);
                      final clampedPosition = _clampPosition(
                          Offset(widget.shapeData.posX, widget.shapeData.posY));
                      widget.shapeData.posX = clampedPosition.dx;
                      widget.shapeData.posY = clampedPosition.dy;
                    });
                  }
                },
                child: MouseRegion(
                  cursor: SystemMouseCursors.resizeDownRight,
                  child: Container(
                    width: 24.w,
                    height: 24.h,
                    decoration: BoxDecoration(
                      color: Colors.grey.withOpacity(0.7),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
