import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  Future<http.Response> createPost(String title, String body, int userId) async {
    final response = await http.post(
      Uri.parse('https://api.warpcast.com/v2/users'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(<String, dynamic>{
        'title': title,
        'body': body,
        'userId': userId,
      }),
    );

    if (response.statusCode == 201) {
      return response;
    } else {
      throw Exception('Failed to create post.');
    }
  }
}