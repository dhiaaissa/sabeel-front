import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:sabeel/features/programme/emplois/model/job_offer_model.dart';

class JobService {
  final String baseUrl = 'http://10.0.2.2:8080/job';

  Future<List<JobOffer>> getJobOffers({String? criteria, int page = 0, int size = 10}) async {
    try {
      // Build URI with query parameters
      final uri = Uri.parse(baseUrl).replace(
        queryParameters: {
          'criteria': criteria ?? '',
          'page': '$page',
          'size': '$size',
        },
      );

      // Make the GET request
      final response = await http.get(
        uri,
        headers: {'Content-Type': 'application/json'},
      ).timeout(const Duration(seconds: 10));

      // Handle the response
      if (response.statusCode == 200) {
        // Decode using utf8 to handle special characters
        final decodedBody = utf8.decode(response.bodyBytes);
        final List<dynamic> content = jsonDecode(decodedBody)['content'];

        // Map the JSON to a list of JobOffer objects
        return content.map((json) => JobOffer.fromJson(json)).toList();
      } else {
        throw HttpException(
          'Failed to load job offers: ${response.statusCode} - ${response.reasonPhrase}',
        );
      }
    } on SocketException {
      throw const HttpException('Network error. Please check your connection.');
    } on TimeoutException {
      throw const HttpException('Request timed out. Please try again.');
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }
}
