import 'package:http/http.dart' as http;
import 'dart:convert';

Future<List<dynamic>> getCalendar(int year) async {
  final url = Uri.parse("http://127.0.0.1:8000/calendar/$year");
  final response = await http.get(url);

  if (response.statusCode != 200) {
    throw Exception("Failed to load calendar");
  }

  return jsonDecode(response.body) as List<dynamic>;
}