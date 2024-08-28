import 'dart:convert';
import 'package:http/http.dart' as http;

class TicketService {
  final String baseUrl = 'http://10.0.2.2:8080/api/v1/tickets';

  Future<String> purchaseTicket({
    required String userId,
    required String eventId,
    required double cost,
    required String section,
    required String seat,
    required String authToken,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/purchase'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $authToken',
      },
      body: jsonEncode({
        'userId': userId,
        'eventId': eventId,
        'cost': cost,
        'section': section,
        'seat': seat,
      }),
    );

    if (response.statusCode == 200) {
      return response.body; // Assuming the response contains the payment URL
    } else {
      throw Exception('Failed to initiate ticket purchase');
    }
  }

  Future<String> verifyPaymentAndSaveTicket({
    required String paymentId,
    required String userId,
    required String eventId,
    required double cost,
    required String section,
    required String seat,
    required String authToken,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/verify'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $authToken',
      },
      body: jsonEncode({
        'paymentId': paymentId,
        'userId': userId,
        'eventId': eventId,
        'cost': cost,
        'section': section,
        'seat': seat,
      }),
    );

    if (response.statusCode == 200) {
      return response.body; // Success message
    } else {
      throw Exception('Failed to verify payment');
    }
  }
}
