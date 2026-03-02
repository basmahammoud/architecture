import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'color_picker_dialog.dart';

class ColorPickerRow extends StatelessWidget {
  final String label;
  final Color color;
  final Function(Color) onColorSelected;

  const ColorPickerRow(this.label, this.color, this.onColorSelected,
      {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(label, style: TextStyle(fontSize: 14.sp)),
        SizedBox(width: 10.w),
        GestureDetector(
          onTap: () async {
            Color? selected = await showDialog(
              context: context,
              builder: (_) => ColorPickerDialog(initialColor: color),
            );
            if (selected != null) onColorSelected(selected);
          },
          child: Container(
            width: 30,
            height: 30,
            color: color,
          ),
        )
      ],
    );
  }
}
