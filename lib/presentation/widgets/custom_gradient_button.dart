import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/constants/constants.dart';

class CustomGradientButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double? width;
  final double? height;
  final Gradient? gradient;

  const CustomGradientButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.width,
    this.height,
    this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30.r),
        ),
        backgroundColor: Constants.transparent,
        shadowColor: Constants.transparent,
      ),
      child: Ink(
        decoration: BoxDecoration(
          gradient: gradient ??
              const LinearGradient(
                colors: [
                  Constants.try1,
                  Constants.try1,
                  Constants.try3,
                ],
              ),
          borderRadius: BorderRadius.circular(30.r),
        ),
        child: Container(
          width: (width ?? 140.w),
          height: (height ?? 50.h),
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(vertical: 10.h),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 18.sp,
              color: Constants.text,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
//
// import '../../core/constants/constants.dart';
//
// class CustomGradientButton extends StatelessWidget {
//   final String text;
//   final VoidCallback onPressed;
//   final double width;
//   final double height;
//   final Gradient? gradient;
//
//   const CustomGradientButton({
//     super.key,
//     required this.text,
//     required this.onPressed,
//     this.width = 150,
//     this.height = 50,
//     this.gradient,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return ElevatedButton(
//       onPressed: onPressed,
//       style: ElevatedButton.styleFrom(
//         padding: EdgeInsets.zero,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(30),
//         ),
//         backgroundColor: Constants.transparent,
//         shadowColor: Constants.transparent,
//       ),
//       child: Ink(
//         decoration: BoxDecoration(
//           gradient: gradient ??
//               const LinearGradient(
//                 colors: [
//                   Constants.primaryGradientStart,
//                   Constants.primaryGradientEnd
//                 ],
//               ),
//           borderRadius: BorderRadius.circular(30),
//         ),
//         child: Container(
//           width: width,
//           height: height,
//           alignment: Alignment.center,
//           padding: const EdgeInsets.symmetric(vertical: 14),
//           child: Text(
//             text,
//             style: const TextStyle(fontSize: 18, color: Constants.text),
//           ),
//         ),
//       ),
//     );
//   }
// }
