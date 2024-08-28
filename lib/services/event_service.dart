import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:sabeel/features/programme/event/model/event_model.dart';

class EventService {
  final String baseUrl = 'http://10.0.2.2:8080/api/v1/events';

  Future<Map<String, dynamic>> getEvents({
    String? criteria,
    int page = 0,
    int size = 20,
    required String authToken,
  }) async {
    final response = await http.get(
      Uri.parse('$baseUrl/all?criteria=${criteria ?? ''}&page=$page&size=$size'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $authToken',
      },
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(utf8.decode(response.bodyBytes));
      final List<EventModel> events = (json['content'] as List)
          .map((data) => EventModel.fromJson(data))
          .toList();

      return {
        'events': events,
        'currentPage': json['page']['number'],
        'totalPages': json['page']['totalPages'],
      };
    } else {
      throw Exception('Failed to load events');
    }
  }

  Future<EventModel> getEventById(String id, {required String authToken}) async {
    final response = await http.get(
      Uri.parse('$baseUrl/$id'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $authToken',
      },
    );

    if (response.statusCode == 200) {
      return EventModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load event');
    }
  }
}
