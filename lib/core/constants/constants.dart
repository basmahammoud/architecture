import 'package:flutter/material.dart';

class Constants {
  //سادسا
  static const String baseUrl = 'http://192.168.74.92:8000/api';
  static const String imageUrl = 'http://192.168.74.92:8000/';
  static const String loginUrl = '$baseUrl/login';
  static const String registerUrl = '$baseUrl/register';
  static const String userprofileUrl = '$baseUrl/profile';
  static const String editprofileUrl = '$baseUrl/profile';
  static const String resetcodeUrl = '$baseUrl/sendresetcode';
  static const String resetpasswordUrl = '$baseUrl/resetpasswordcode';
  static const String verifyEmailUrl = '$baseUrl/verifyemail';
  static const String categoriesUrl = '$baseUrl/categories';
  static String subCategoriesUrl(int categoryId) =>
      '$categoriesUrl/$categoryId/subcategories';
  static const String contentType = 'application/json';
  static const String POST = 'POST';
  static const String GET = 'GET';
  static String? authToken;
  static const Color primaryGradientStart = Color(0xFF8F72FA);
  static const Color primaryGradientEnd = Color(0xFFC884E7);
  // static const Color buttonGradientStart = Color(0xFF4A00E0);
  // static const Color buttonGradientEnd = Color(0xFF8E2DE2);
  static const Color waveBlobColor = Color(0xFF853BB6);
  static const Color InnerWaveBlobColor = Color(0xFFDA97F3);
  static const Color text = Colors.white;
  static const Color icon = Colors.white60;
  static const Color ActiveColor = Colors.white;
  static const Color CheckColor = Colors.purple;
  static const Color white70 = Colors.white70;
  static const Color transparent = Colors.transparent;
  static const Color try1 = Color(0xffcc73cc);
  static const Color try2 = Color(0xfffd0f57);
  static const Color try3 = Color(0xfffffd44);
  static const Color try4 = Color(0xFF7E0055);
}
