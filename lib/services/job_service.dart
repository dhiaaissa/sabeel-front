import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:sabeel/features/programme/emplois/model/job_offer_model.dart';

class JobService {
  final String baseUrl = 'http://10.0.2.2:8080/api/v1/jobs';

  Future<Map<String, dynamic>> getJobOffers({
    String? criteria,
    int page = 0,
    int size = 20,
  }) async {
    final response = await http.get(
      Uri.parse('$baseUrl/all?criteria=${criteria ?? ''}&page=$page&size=$size'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(utf8.decode(response.bodyBytes));
      final List<JobOffer> offers = (json['content'] as List)
          .map((data) => JobOffer.fromJson(data))
          .toList();

      // Access the correct keys according to the backend response
      final currentPage = json['page']?['number'] ?? 0;
      final totalPages = json['page']?['totalPages'] ?? 1;

      return {
        'offers': offers,
        'currentPage': currentPage,
        'totalPages': totalPages,
      };
    } else {
      throw Exception('Failed to load job offers');
    }
  }


    Future<List<JobOffer>> getRecommendedJobs(String token) async {
    final response = await http.get(
      Uri.parse('$baseUrl/recommandations'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token', // Ensure to pass the token for authenticated request
      },
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(utf8.decode(response.bodyBytes));
      return (json as List).map((data) => JobOffer.fromJson(data)).toList();
    } else {
      throw Exception('Failed to load recommended job offers');
    }
  }
}
