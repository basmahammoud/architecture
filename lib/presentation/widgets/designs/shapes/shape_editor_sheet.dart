import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'color_picker_row.dart';

class ShapeEditorSheet extends StatelessWidget {
  final Color fillColor;
  final Color borderColor;
  final double borderWidth;
  final bool fillShape;
  final Function(Color, Color, double, bool) onUpdate;

  const ShapeEditorSheet({
    super.key,
    required this.fillColor,
    required this.borderColor,
    required this.borderWidth,
    required this.fillShape,
    required this.onUpdate,
  });

  @override
  Widget build(BuildContext context) {
    Color tempFill = fillColor;
    Color tempBorder = borderColor;
    double tempWidth = borderWidth;
    bool tempFillShape = fillShape;

    return StatefulBuilder(
      builder: (context, setState) {
        return Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ColorPickerRow("لون التعبئة:", tempFill, (color) {
                setState(() => tempFill = color);
              }),
              SizedBox(height: 12.h),
              ColorPickerRow("لون الحواف:", tempBorder, (color) {
                setState(() => tempBorder = color);
              }),
              SizedBox(height: 12.h),
              Row(
                children: [
                  Text("سماكة الحواف:", style: TextStyle(fontSize: 14.sp)),
                  Expanded(
                    child: Slider(
                      value: tempWidth,
                      min: 1,
                      max: 10,
                      onChanged: (value) => setState(() => tempWidth = value),
                    ),
                  ),
                  Text(tempWidth.toStringAsFixed(1)),
                ],
              ),
              SizedBox(height: 12.h),
              Row(
                children: [
                  Text("نوع التعبئة:", style: TextStyle(fontSize: 14.sp)),
                  Switch(
                    value: tempFillShape,
                    onChanged: (value) => setState(() => tempFillShape = value),
                  ),
                  Text(tempFillShape ? "تعبئة" : "حواف فقط"),
                ],
              ),
              SizedBox(height: 20.h),
              ElevatedButton(
                onPressed: () {
                  onUpdate(tempFill, tempBorder, tempWidth, tempFillShape);
                  Navigator.pop(context);
                },
                child: Text("حفظ"),
              )
            ],
          ),
        );
      },
    );
  }
}
