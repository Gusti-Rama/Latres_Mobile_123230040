import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiProvider {
  static const String baseUrl = 'https://api.tvmaze.com';

  Future<List<Map<String, dynamic>>> fetchShows() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/shows'));
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.cast<Map<String, dynamic>>();
      } else {
        throw Exception('Gagal memuat');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<Map<String, dynamic>> fetchShowDetails(int id) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/shows/$id'));
      if (response.statusCode == 200) {
        return json.decode(response.body) as Map<String, dynamic>;
      } else {
        throw Exception('Gagal memuat detail');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
