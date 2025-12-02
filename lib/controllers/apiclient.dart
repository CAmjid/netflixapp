import 'dart:convert';
import 'dart:io';
import 'package:http/io_client.dart';

class ApiClient {
  static final HttpClient _httpClient = HttpClient()
    ..badCertificateCallback =
        (X509Certificate cert, String host, int port) => true;

  static final IOClient client = IOClient(_httpClient);

  static Future<Map<String, dynamic>?> getJson(String url) async {
    try {
      final response = await client.get(Uri.parse(url));
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        print(' Request failed with status: ${response.statusCode}');
      }
    } catch (e) {
      print(' Error fetching $url: $e');
    }
    return null;
  }
}
