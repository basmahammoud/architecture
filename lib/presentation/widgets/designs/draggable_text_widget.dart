// import 'package:flutter/material.dart';
// import 'package:flutter_colorpicker/flutter_colorpicker.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:google_fonts/google_fonts.dart';
//
// import '../../../data/models/designs/text_data.dart';
//
// class DraggableEditableText extends StatefulWidget {
//   final VoidCallback onDelete;
//   final TextModel textData;
//   const DraggableEditableText({
//     super.key,
//     required this.onDelete,
//     required this.textData,
//   });
//
//   @override
//   State<DraggableEditableText> createState() => _DraggableEditableTextState();
// }
//
// class _DraggableEditableTextState extends State<DraggableEditableText> {
//   Offset position = const Offset(50, 50);
//   TextEditingController textController = TextEditingController(text: 'نص جديد');
//
//   String get textData => textController.text;
//   double fontSize = 24.sp;
//   Color fontColor = Colors.black;
//   String selectedFont = 'Cairo';
//   TextAlign alignment = TextAlign.center;
//
//   // التحكم في الشكل
//   bool isBold = false;
//   bool isItalic = false;
//   bool isUnderline = false;
//
//   bool isSelected = false;
//
//   void showTextEditor() {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       builder: (ctx) {
//         return StatefulBuilder(builder: (ctx, setModalState) {
//           return Padding(
//             padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 32.h),
//             child: SingleChildScrollView(
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   TextField(
//                     controller: textController,
//                     maxLines: null,
//                     decoration: const InputDecoration(labelText: "اكتب نصك"),
//                     onChanged: (_) => setState(() {}),
//                   ),
//                   SizedBox(height: 10.h),
//
//                   // التحكم بالحجم
//                   Row(
//                     children: [
//                       Text("الحجم:", style: TextStyle(fontSize: 14.sp)),
//                       Expanded(
//                         child: Slider(
//                           value: fontSize,
//                           min: 12.sp,
//                           max: 64.sp,
//                           onChanged: (value) {
//                             setModalState(() => fontSize = value);
//                             setState(() {});
//                           },
//                         ),
//                       ),
//                       Text(fontSize.toInt().toString(),
//                           style: TextStyle(fontSize: 12.sp))
//                     ],
//                   ),
//                   SizedBox(height: 10.h),
//
//                   // المحاذاة
//                   Row(
//                     children: [
//                       Text("المحاذاة:", style: TextStyle(fontSize: 14.sp)),
//                       SizedBox(width: 8.w),
//                       DropdownButton<TextAlign>(
//                         value: alignment,
//                         onChanged: (value) {
//                           if (value != null) {
//                             setModalState(() => alignment = value);
//                             setState(() {});
//                           }
//                         },
//                         items: const [
//                           DropdownMenuItem(
//                               value: TextAlign.right, child: Text("يمين")),
//                           DropdownMenuItem(
//                               value: TextAlign.center, child: Text("وسط")),
//                           DropdownMenuItem(
//                               value: TextAlign.left, child: Text("يسار")),
//                         ],
//                       )
//                     ],
//                   ),
//                   SizedBox(height: 10.h),
//
//                   // نوع الخط
//                   Row(
//                     children: [
//                       Text("نوع الخط:", style: TextStyle(fontSize: 14.sp)),
//                       SizedBox(width: 8.w),
//                       DropdownButton<String>(
//                         value: selectedFont,
//                         onChanged: (value) {
//                           if (value != null) {
//                             setModalState(() => selectedFont = value);
//                             setState(() {});
//                           }
//                         },
//                         items: ['Cairo', 'Roboto', 'Lato', 'Changa']
//                             .map((font) => DropdownMenuItem(
//                                 value: font, child: Text(font)))
//                             .toList(),
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 10.h),
//
//                   // أدوات التنسيق
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceAround,
//                     children: [
//                       IconButton(
//                         onPressed: () {
//                           setModalState(() => isBold = !isBold);
//                           setState(() {});
//                         },
//                         icon: Icon(Icons.format_bold,
//                             color: isBold ? Colors.blue : Colors.black),
//                       ),
//                       IconButton(
//                         onPressed: () {
//                           setModalState(() => isItalic = !isItalic);
//                           setState(() {});
//                         },
//                         icon: Icon(Icons.format_italic,
//                             color: isItalic ? Colors.blue : Colors.black),
//                       ),
//                       IconButton(
//                         onPressed: () {
//                           setModalState(() => isUnderline = !isUnderline);
//                           setState(() {});
//                         },
//                         icon: Icon(Icons.format_underline,
//                             color: isUnderline ? Colors.blue : Colors.black),
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 10.h),
//
//                   // اختيار اللون
//                   ElevatedButton(
//                     onPressed: () {
//                       showDialog(
//                         context: context,
//                         builder: (_) => AlertDialog(
//                           title: Text("اختيار اللون",
//                               style: TextStyle(fontSize: 16.sp)),
//                           content: SingleChildScrollView(
//                             child: ColorPicker(
//                               pickerColor: fontColor,
//                               onColorChanged: (color) {
//                                 setModalState(() => fontColor = color);
//                                 setState(() {});
//                               },
//                               enableAlpha: false,
//                               labelTypes: const [],
//                               pickerAreaHeightPercent: 0.8,
//                             ),
//                           ),
//                           actions: [
//                             TextButton(
//                               onPressed: () {
//                                 setState(() {});
//                                 Navigator.of(context).pop();
//                               },
//                               child:
//                                   Text("تم", style: TextStyle(fontSize: 14.sp)),
//                             ),
//                           ],
//                         ),
//                       );
//                     },
//                     child:
//                         Text("تغيير اللون", style: TextStyle(fontSize: 14.sp)),
//                   ),
//                   SizedBox(height: 20.h),
//                 ],
//               ),
//             ),
//           );
//         });
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Positioned(
//       left: position.dx,
//       top: position.dy,
//       child: GestureDetector(
//         onPanUpdate: (details) {
//           setState(() {
//             position += details.delta * 0.7;
//           });
//         },
//         onTap: () {
//           setState(() {
//             isSelected = !isSelected;
//           });
//           showTextEditor();
//         },
//         child: Stack(
//           clipBehavior: Clip.none,
//           children: [
//             Container(
//               width: 250.w,
//               padding: EdgeInsets.all(4.w),
//               decoration: isSelected
//                   ? BoxDecoration(
//                       border: Border.all(color: Colors.blueAccent, width: 1),
//                       borderRadius: BorderRadius.circular(8),
//                     )
//                   : null,
//               child: Text(
//                 textController.text,
//                 textAlign: alignment,
//                 style: GoogleFonts.getFont(
//                   selectedFont,
//                   fontSize: fontSize,
//                   color: fontColor,
//                   fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
//                   fontStyle: isItalic ? FontStyle.italic : FontStyle.normal,
//                   decoration: isUnderline
//                       ? TextDecoration.underline
//                       : TextDecoration.none,
//                 ),
//               ),
//             ),
//
//             // أيقونة الحذف
//             if (isSelected)
//               Positioned(
//                 top: -12,
//                 right: -12,
//                 child: GestureDetector(
//                   onTap: () {
//                     widget.onDelete();
//                   },
//                   child: Container(
//                     decoration: BoxDecoration(
//                       color: Colors.red,
//                       shape: BoxShape.circle,
//                     ),
//                     padding: EdgeInsets.all(4),
//                     child: Icon(Icons.close, color: Colors.white, size: 16),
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
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../data/models/designs/text_data.dart';

class DraggableEditableText extends StatefulWidget {
  final TextModel textData;
  final VoidCallback onDelete;
  final Function(TextModel) onTextUpdated;

  const DraggableEditableText({
    super.key,
    required this.textData,
    required this.onDelete,
    required this.onTextUpdated,
  });

  @override
  State<DraggableEditableText> createState() => _DraggableEditableTextState();
}

class _DraggableEditableTextState extends State<DraggableEditableText> {
  late Offset position;
  late TextEditingController textController;
  late double fontSize;
  late Color fontColor;
  late String selectedFont;
  late TextAlign alignment;
  late bool isBold;
  late bool isItalic;
  late bool isUnderline;
  bool isSelected = false;

  // قائمة بالخطوط المتاحة
  final List<String> availableFonts = [
    'Cairo',
    'Roboto',
    'Open Sans',
    'Tajawal',
    'Changa',
    'Lato'
  ];

  @override
  void initState() {
    super.initState();
    // التأكد من أن الخط المختار موجود في القائمة المتاحة
    final initialFont = widget.textData.fontFamily;
    selectedFont = availableFonts.contains(initialFont)
        ? initialFont
        : availableFonts.first;

    position = Offset(widget.textData.posX, widget.textData.posY);
    textController = TextEditingController(text: widget.textData.content);
    fontSize = widget.textData.fontSize.toDouble();
    fontColor = Color(widget.textData.fontColor);
    alignment = _getTextAlign(widget.textData.textAlign);
    isBold = widget.textData.isBold;
    isItalic = widget.textData.isItalic;
    isUnderline = widget.textData.isUnderline;
  }

  TextAlign _getTextAlign(String align) {
    switch (align) {
      case 'right':
        return TextAlign.right;
      case 'center':
        return TextAlign.center;
      case 'left':
        return TextAlign.left;
      default:
        return TextAlign.center;
    }
  }

  String _getTextAlignString(TextAlign align) {
    switch (align) {
      case TextAlign.right:
        return 'right';
      case TextAlign.center:
        return 'center';
      case TextAlign.left:
        return 'left';
      default:
        return 'center';
    }
  }

  void _updateTextData() {
    final updatedText = TextModel(
      posX: position.dx,
      posY: position.dy,
      content: textController.text,
      fontSize: fontSize,
      fontColor: fontColor.value,
      fontFamily: selectedFont,
      textAlign: _getTextAlignString(alignment),
      isBold: isBold,
      isItalic: isItalic,
      isUnderline: isUnderline,
    );

    widget.onTextUpdated(updatedText);
  }

  TextStyle _getTextStyle() {
    // استخدام الخطوط الآمنة فقط
    try {
      return GoogleFonts.getFont(
        selectedFont,
        fontSize: fontSize,
        color: fontColor,
        fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
        fontStyle: isItalic ? FontStyle.italic : FontStyle.normal,
        decoration:
            isUnderline ? TextDecoration.underline : TextDecoration.none,
      );
    } catch (e) {
      // في حالة فشل تحميل الخط، استخدام الخط الافتراضي
      return TextStyle(
        fontSize: fontSize,
        color: fontColor,
        fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
        fontStyle: isItalic ? FontStyle.italic : FontStyle.normal,
        decoration:
            isUnderline ? TextDecoration.underline : TextDecoration.none,
        fontFamily: 'Roboto', // خط افتراضي آمن
      );
    }
  }

  void showTextEditor() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return StatefulBuilder(builder: (ctx, setModalState) {
          return Padding(
            padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 32.h),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: textController,
                    maxLines: null,
                    decoration: const InputDecoration(labelText: "اكتب نصك"),
                    onChanged: (_) {
                      setState(() {});
                      _updateTextData();
                    },
                  ),
                  SizedBox(height: 10.h),

                  // التحكم بالحجم
                  Row(
                    children: [
                      Text("الحجم:", style: TextStyle(fontSize: 14.sp)),
                      Expanded(
                        child: Slider(
                          value: fontSize,
                          min: 12.sp,
                          max: 64.sp,
                          onChanged: (value) {
                            setModalState(() => fontSize = value);
                            setState(() {});
                            _updateTextData();
                          },
                        ),
                      ),
                      Text(fontSize.toInt().toString(),
                          style: TextStyle(fontSize: 12.sp))
                    ],
                  ),
                  SizedBox(height: 10.h),

                  // المحاذاة
                  Row(
                    children: [
                      Text("المحاذاة:", style: TextStyle(fontSize: 14.sp)),
                      SizedBox(width: 8.w),
                      DropdownButton<TextAlign>(
                        value: alignment,
                        onChanged: (value) {
                          if (value != null) {
                            setModalState(() => alignment = value);
                            setState(() {});
                            _updateTextData();
                          }
                        },
                        items: const [
                          DropdownMenuItem(
                              value: TextAlign.right, child: Text("يمين")),
                          DropdownMenuItem(
                              value: TextAlign.center, child: Text("وسط")),
                          DropdownMenuItem(
                              value: TextAlign.left, child: Text("يسار")),
                        ],
                      )
                    ],
                  ),
                  SizedBox(height: 10.h),

                  // نوع الخط (محدود بالخطوط المتاحة فقط)
                  Row(
                    children: [
                      Text("نوع الخط:", style: TextStyle(fontSize: 14.sp)),
                      SizedBox(width: 8.w),
                      DropdownButton<String>(
                        value: selectedFont,
                        onChanged: (value) {
                          if (value != null) {
                            setModalState(() => selectedFont = value);
                            setState(() {});
                            _updateTextData();
                          }
                        },
                        items: availableFonts
                            .map((font) => DropdownMenuItem(
                                  value: font,
                                  child: Text(font),
                                ))
                            .toList(),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),

                  // أدوات التنسيق
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      IconButton(
                        onPressed: () {
                          setModalState(() => isBold = !isBold);
                          setState(() {});
                          _updateTextData();
                        },
                        icon: Icon(Icons.format_bold,
                            color: isBold ? Colors.blue : Colors.black),
                      ),
                      IconButton(
                        onPressed: () {
                          setModalState(() => isItalic = !isItalic);
                          setState(() {});
                          _updateTextData();
                        },
                        icon: Icon(Icons.format_italic,
                            color: isItalic ? Colors.blue : Colors.black),
                      ),
                      IconButton(
                        onPressed: () {
                          setModalState(() => isUnderline = !isUnderline);
                          setState(() {});
                          _updateTextData();
                        },
                        icon: Icon(Icons.format_underline,
                            color: isUnderline ? Colors.blue : Colors.black),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),

                  // اختيار اللون
                  ElevatedButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: Text("اختيار اللون",
                              style: TextStyle(fontSize: 16.sp)),
                          content: SingleChildScrollView(
                            child: ColorPicker(
                              pickerColor: fontColor,
                              onColorChanged: (color) {
                                setModalState(() => fontColor = color);
                                setState(() {});
                                _updateTextData();
                              },
                              enableAlpha: false,
                              labelTypes: const [],
                              pickerAreaHeightPercent: 0.8,
                            ),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child:
                                  Text("تم", style: TextStyle(fontSize: 14.sp)),
                            ),
                          ],
                        ),
                      );
                    },
                    child:
                        Text("تغيير اللون", style: TextStyle(fontSize: 14.sp)),
                  ),
                  SizedBox(height: 20.h),
                ],
              ),
            ),
          );
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: position.dx,
      top: position.dy,
      child: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            position += details.delta * 0.7;
          });
          _updateTextData();
        },
        onTap: () {
          setState(() {
            isSelected = !isSelected;
          });
          showTextEditor();
        },
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 250.w,
              padding: EdgeInsets.all(4.w),
              decoration: isSelected
                  ? BoxDecoration(
                      border: Border.all(color: Colors.blueAccent, width: 1),
                      borderRadius: BorderRadius.circular(8),
                    )
                  : null,
              child: Text(
                textController.text,
                textAlign: alignment,
                style: _getTextStyle(), // استخدام الدالة المعدلة
              ),
            ),
            if (isSelected)
              Positioned(
                top: -12,
                right: -12,
                child: GestureDetector(
                  onTap: widget.onDelete,
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(4),
                    child:
                        const Icon(Icons.close, color: Colors.white, size: 16),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
