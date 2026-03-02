import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';

class WaveBlobPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // إعداد الطلاء الخارجي
    final paint = Paint()
      ..color = Constants.try3 // اللون مع الشفافية
      ..style = PaintingStyle.fill // ملء الشكل
      ..blendMode = BlendMode.src; // يرسم اللون كما هو بدون تداخل
    final path = Path(); // إنشاء مسار جديد

    // WaveBlob الخارجي
    path.moveTo(size.width * 0.5,
        size.height * 0.2); // بدء الشكل من منتصف العرض وارتفاع قليل

    // منحنى إلى أعلى اليمين
    path.quadraticBezierTo(
        size.width * 0.45, //55
        size.height * 0.05, // نقطة التحكم //0.1
        size.width * 0.95, // تم
        size.height * 0.3); // نهاية المنحنى

    // منحنى إلى أسفل اليمين
    path.quadraticBezierTo(
        size.width * 1.1,
        size.height * 0.5, // نقطة التحكم
        size.width * 0.7,
        size.height * 0.8); // نهاية المنحنى

    // منحنى إلى أسفل اليسار
    path.quadraticBezierTo(
        size.width * 0.4,
        size.height * 1.0, // نقطة التحكم
        size.width * 0.1,
        size.height * 0.7); // نهاية المنحنى

    // منحنى إلى أعلى اليسار
    path.quadraticBezierTo(
        -size.width * 0.1,
        size.height * 0.5, // نقطة التحكم
        size.width * 0.1,
        size.height * 0.3); // نهاية المنحنى

    // منحنى إلى أسفل الوسط
    path.quadraticBezierTo(
        size.width * 0.3,
        size.height * 0.0, // نقطة التحكم
        size.width * 0.72,
        size.height * 0.2); // نهاية المنحنى
    path.close(); // إغلاق الشكل

    // رسم الويف بلوب الخارجي
    canvas.drawPath(path, paint);

    // إعداد الطلاء الداخلي
    // final innerPaint = Paint()
    //   ..color = Constants.try1 // لون الشكل الداخلي مع الشفافية
    //   ..style = PaintingStyle.fill // ملء الشكل
    //   ..blendMode = BlendMode.src; // يرسم اللون كما هو بدون تداخل
    final innerPaint = Paint()
      ..shader = LinearGradient(
        colors: [
          Constants.try1,
          Constants.try1,
          Constants.white70,
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill
      ..blendMode = BlendMode.src;
    final innerPath = Path(); // إنشاء مسار جديد للشكل الداخلي

    // بدء الشكل الداخلي من نقطة مناسبة
    innerPath.moveTo(size.width * 0.6, size.height * 0.25); // تغيير الموضع

    // منحنى إلى أعلى اليمين
    innerPath.quadraticBezierTo(
        size.width * 0.8,
        size.height * 0.2, // نقطة التحكم
        size.width * 0.9,
        size.height * 0.35); // نهاية المنحنى

    // منحنى إلى أسفل اليمين
    innerPath.quadraticBezierTo(
        size.width * 1.0,
        size.height * 0.55, // نقطة التحكم
        size.width * 0.85,
        size.height * 0.7); // نهاية المنحنى

    // منحنى إلى أسفل اليسار
    innerPath.quadraticBezierTo(
        size.width * 0.45,
        size.height * 0.95, // نقطة التحكم
        size.width * 0.09,
        size.height * 0.69); // نهاية المنحنى

    // منحنى إلى أعلى اليسار
    innerPath.quadraticBezierTo(
        size.width * 0.0,
        size.height * 0.40, // نقطة التحكم //45
        size.width * 0.05, //0.2
        size.height * 0.3); // نهاية المنحنى

    // منحنى إلى أسفل الوسط
    innerPath.quadraticBezierTo(
        size.width * 0.8,
        size.height * 0.01, // نقطة التحكم
        size.width * 0.9,
        size.height * 0.4); // نهاية المنحنى
    innerPath.close(); // إغلاق الشكل الداخلي

    // رسم الويف بلوب الداخلي
    canvas.drawPath(innerPath, innerPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) =>
      false; // لا يتطلب إعادة الرسم
}
