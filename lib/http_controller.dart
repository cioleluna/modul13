
import 'dart:convert';
import 'package:http/http.dart' as http;

class HttpController {
  static const String baseUrl =
      'https://6b0bd0a94c1437f1e514601e.mockapi.io/api/v1/users';

  // READ: Mengambil seluruh data users
  static Future<List<Map<String, dynamic>>> getUsers() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.cast<Map<String, dynamic>>();
    } else {
      throw Exception('Gagal mengambil data users');
    }
  }

  // CREATE: Menambahkan data users
  static Future<void> createUsers(
    String title,
    String description,
  ) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'title': title,
        'description': description,
      }),
    );

    if (response.statusCode != 201) {
      throw Exception('Gagal menambahkan data users');
    }
  }
}
