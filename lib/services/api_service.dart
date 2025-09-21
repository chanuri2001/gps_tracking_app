// lib/services/api_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config.dart';

class ApiService {
  // Example: Fetch a list of tickets (modify according to your actual endpoint)
  static Future<List<dynamic>> fetchTickets() async {
    final url = Uri.parse('${AppConfig.baseUrl}api/tickets'); // adjust endpoint
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to fetch tickets');
    }
  }
}
