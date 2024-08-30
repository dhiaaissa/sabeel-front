import 'dart:convert';
import 'package:http/http.dart' as http;

class TicketService {
  final String baseUrl = 'http://10.0.2.2:8080/api/v1/tickets';

  Future<String?> purchaseTicket({
  required String userId,
  required String eventId,
  required String section,
  required String seat,
  required String cost,
  required String token,
}) async { Future<String?> purchaseTicket({
    required String userId,
    required String eventId,
    required String section,
    required String seat,
    required String cost,
    required String token,
  }) async {
    try {
      print("Token being sent: $token");

      final response = await http.post(
        Uri.parse('$baseUrl/purchase'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'userId': userId,
          'eventId': eventId,
          'section': section,
          'seat': seat,
          'cost': cost,
        }),
      );

      if (response.statusCode == 200) {
        print("Purchase successful: ${response.body}");
        return response.body; // Return the payment URL or confirmation message
      } else {
        print("Failed to purchase ticket: ${response.statusCode}");
        print("Error: ${response.body}");
        return null; // Return null if there's an error
      }
    } catch (e) {
      print("Exception during ticket purchase: $e");
      return null; // Return null if there's an exception
    }
  }

  try {
    // Log the token
    print("Token being sent: $token");

    final response = await http.post(
      Uri.parse('$baseUrl/purchase'
          '?userId=$userId'
          '&eventId=$eventId'
          '&cost=$cost'
          '&section=$section'
          '&seat=$seat'),
      headers: {
        'Authorization': 'Bearer $token', // Ensure the token is correct
      },
    );

    // Handle response
    if (response.statusCode == 200) {
      print("Purchase successful: ${response.body}");
      return response.body; // Return payment URL or confirmation message
    } else {
      print("Failed to purchase ticket: ${response.statusCode}");
      print("Error: ${response.body}");
      return null;
    }
  } catch (e) {
    print("Exception during ticket purchase: $e");
    return null;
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
