import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:sabeel/features/mission/models/mission_model.dart';

class MissionService {
  final String baseUrl = 'http://10.0.2.2:8080/api/v1/mission';

  Future<Map<String, dynamic>> getMissions({
    String? criteria,
    int page = 0,
    int size = 20,
  }) async {
    try {
      print('Fetching missions from: $baseUrl/all?criteria=${criteria ?? ''}&page=$page&size=$size');
      final response = await http.get(
        Uri.parse('$baseUrl/all?criteria=${criteria ?? ''}&page=$page&size=$size'),
        headers: {'Content-Type': 'application/json'},
      );

      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200) {
        final json = jsonDecode(utf8.decode(response.bodyBytes));
        final List<Mission> missions = (json['content'] as List)
              .map((data) => Mission.fromJson(data))
                .toList();

        print('Parsed missions: $missions');

        final currentPage = json['page']?['number'] ?? 0;
        final totalPages = json['page']?['totalPages'] ?? 1;

        return {
          'missions': missions,
          'currentPage': currentPage,
          'totalPages': totalPages,
        };
      } else {
        throw Exception('Failed to load missions: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching missions: $e');
      rethrow;
    }
  }
}
