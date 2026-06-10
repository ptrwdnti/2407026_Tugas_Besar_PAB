import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/note_model.dart';

class NoteService {
  // Ganti sesuai device Anda
  static const String baseUrl = 'http://192.168.0.102/english_api/'; // Emulator
  // static const String baseUrl = 'http://localhost/english_api/'; // Chrome

  // READ - Get all notes
  static Future<List<Note>> getNotes() async {
    try {
      final response = await http.get(
        Uri.parse('${baseUrl}get_notes.php'),
      ).timeout(const Duration(seconds: 10));

      print('GET Response status: ${response.statusCode}');
      print('GET Response body: ${response.body}');

      if (response.statusCode == 200) {
        final List<dynamic> body = jsonDecode(response.body);
        return body.map((json) => Note.fromJson(json)).toList();
      } else {
        throw Exception('HTTP Error: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in getNotes: $e');
      throw Exception('Failed to load notes: $e');
    }
  }

  // CREATE - Add new note
  static Future<Note> addNote(String title, String content) async {
    try {
      final response = await http.post(
        Uri.parse('${baseUrl}add_note.php'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'title': title,
          'content': content,
        }),
      ).timeout(const Duration(seconds: 10));

      print('POST Response status: ${response.statusCode}');
      print('POST Response body: ${response.body}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        
        // Return note baru dengan data dari response
        return Note(
          id: data['id'] is int ? data['id'] : int.tryParse(data['id'].toString()) ?? 0,
          title: title,
          content: content,
          createdAt: DateTime.now().toString(),
          updatedAt: DateTime.now().toString(),
        );
      } else {
        throw Exception('Failed to add note: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in addNote: $e');
      throw Exception('Failed to add note: $e');
    }
  }

  // UPDATE - Edit note
  static Future<void> updateNote(int id, String title, String content) async {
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

      print('PUT Response status: ${response.statusCode}');
      print('PUT Response body: ${response.body}');

      if (response.statusCode != 200) {
        throw Exception('Failed to update note: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in updateNote: $e');
      throw Exception('Failed to update note: $e');
    }
  }

  // DELETE - Remove note
  static Future<void> deleteNote(int id) async {
    try {
      final response = await http.delete(
        Uri.parse('${baseUrl}delete_note.php?id=$id'),
      ).timeout(const Duration(seconds: 10));

      print('DELETE Response status: ${response.statusCode}');
      print('DELETE Response body: ${response.body}');

      if (response.statusCode != 200) {
        throw Exception('Failed to delete note: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in deleteNote: $e');
      throw Exception('Failed to delete note: $e');
    }
  }
}