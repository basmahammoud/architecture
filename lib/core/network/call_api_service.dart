import 'dart:convert';

import 'package:http/http.dart' as http;

class CallApiService {
  final http.Client client;

  CallApiService({required this.client});

  // دالة مشتركة للاستدعاء API مع دعم لجميع الـ HTTP Methods
  Future<T> apiRequest<T>({
    required String url,
    required String method,
    required T Function(dynamic) fromJson,
    Map<String, dynamic>? params,
    Map<String, String>? headers,
    String? bearerToken,
  }) async {
    headers ??= {
      'Accept': 'application/json',
    }; // التأكد من أن الـ headers لا تكون null
    headers['Content-Type'] = 'application/json';

    if (bearerToken != null) {
      headers['Authorization'] = 'Bearer $bearerToken';
    }

    http.Response response;

    try {
      switch (method.toUpperCase()) {
        case 'GET':
          final uri = Uri.parse(url).replace(queryParameters: params);
          response = await client.get(uri, headers: headers);
          break;

        case 'POST':
          response = await client.post(
            Uri.parse(url),
            headers: headers,
            body: json.encode(params),
          );
          break;

        case 'PUT':
          response = await client.put(
            Uri.parse(url),
            headers: headers,
            body: json.encode(params),
          );
          break;

        case 'DELETE':
          response = await client.delete(
            Uri.parse(url),
            headers: headers,
            body: json.encode(params),
          );
          break;

        default:
          throw Exception('HTTP METHOD IS NOT SUPPORTED.');
      }

      // التأكد من أن حالة الاستجابة ضمن النطاق الناجح
      if (response.statusCode >= 200 && response.statusCode < 300) {
        print("✅ Success: ${response.statusCode}");
        final data = json.decode(response.body);
        return fromJson(data);
      } else {
        print("❌ Request failed: ${response.statusCode} ${response.body}");
        throw Exception(
            'Request failed: ${response.statusCode} ${response.body}');
      }
    } catch (e) {
      print("🔥 Error: $e");
      throw Exception('Request failed: $e');
    }
  }
}
