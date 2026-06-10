import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://192.168.0.102/english_api/';

  // ============ READ / GET ============
  static Future<List<dynamic>> getNotes() async {
    try {
      final response = await http.get(
        Uri.parse('${baseUrl}get_notes.php'),
      ).timeout(const Duration(seconds: 10));

      print('GET Response: ${response.statusCode}');
      print('GET Body: ${response.body}');

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to load notes: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in getNotes: $e');
      throw Exception('Failed to load notes: $e');
    }
  }

  // ============ CREATE / POST ============
  static Future<Map<String, dynamic>> addNote(String title, String content) async {
    try {
      final response = await http.post(
        Uri.parse('${baseUrl}add_note.php'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'title': title,
          'content': content,
        }),
      ).timeout(const Duration(seconds: 10));

      print('POST Response: ${response.statusCode}');
      print('POST Body: ${response.body}');

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to add note: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in addNote: $e');
      throw Exception('Failed to add note: $e');
    }
  }

  // ============ UPDATE / PUT ============
  static Future<Map<String, dynamic>> updateNote(int id, String title, String content) async {
    try {
      final response = await http.post(
        Uri.parse('${baseUrl}update_note.php'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'id': id,
          'title': title,
          'content': content,
        }),
      ).timeout(const Duration(seconds: 10));

      print('UPDATE Response: ${response.statusCode}');
      print('UPDATE Body: ${response.body}');

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to update note: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in updateNote: $e');
      throw Exception('Failed to update note: $e');
    }
  }

  // ============ DELETE ============
  static Future<Map<String, dynamic>> deleteNote(int id) async {
    try {
      final response = await http.delete(
        Uri.parse('${baseUrl}delete_note.php?id=$id'),
      ).timeout(const Duration(seconds: 10));

      print('DELETE Response: ${response.statusCode}');
      print('DELETE Body: ${response.body}');

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to delete note: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in deleteNote: $e');
      throw Exception('Failed to delete note: $e');
    }
  }
}