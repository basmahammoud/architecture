import 'package\:flutter/material.dart';
import 'package\:flutter\_screenutil/flutter\_screenutil.dart';

import '../../../core/constants/constants.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final IconData prefixIcon;
  final bool obscureText;
  final String? Function(String?)? validator;
  final double? width;
  final double? height;

  const CustomTextField({
    Key? key,
    required this.controller,
    required this.hintText,
    required this.prefixIcon,
    this.obscureText = false,
    this.validator,
    this.width,
    this.height,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: (width ?? 300.w),
      height: (height ?? 35.h),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        style: const TextStyle(color: Constants.text),
        decoration: InputDecoration(
          prefixIcon: Icon(prefixIcon, color: Constants.icon),
          hintText: hintText,
          hintStyle: const TextStyle(color: Constants.text),
          filled: true,
          fillColor: Constants.white70.withOpacity(0.1),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30.r),
            borderSide: BorderSide.none,
          ),
          contentPadding: EdgeInsets.symmetric(
              vertical: 8.h, horizontal: 16.w), // ارفع أو أنزل القيم حسب الحاجة
        ),
        validator: validator,
      ),
    );
  }
}
