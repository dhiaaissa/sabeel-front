import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:sabeel/features/programme/formation/model/training_model.dart';

class TrainingService {
  final String baseUrl = 'http://10.0.2.2:8080/api/v1/trainings';

  Future<Map<String, dynamic>> getTrainings({
    String? criteria,
    int page = 0,
    int size = 20,
    required String authToken,
  }) async {
    final response = await http.get(
      Uri.parse('$baseUrl/all?criteria=${criteria ?? ''}&page=$page&size=$size'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $authToken', // Include the token
      },
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(utf8.decode(response.bodyBytes));
      final List<TrainingModel> trainings = (json['content'] as List)
          .map((data) => TrainingModel.fromJson(data))
          .toList();

      // Access the correct keys according to the backend response
      final currentPage = json['page']?['number'] ?? 0;
      final totalPages = json['page']?['totalPages'] ?? 1;

      return {
        'trainings': trainings,
        'currentPage': currentPage,
        'totalPages': totalPages,
      };
    } else {
      throw Exception('Failed to load trainings');
    }
  }
}
