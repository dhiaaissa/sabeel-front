import 'package:flutter/material.dart';
import 'package:sabeel/services/ticket_service.dart';

class TicketProvider with ChangeNotifier {
  final TicketService _ticketService = TicketService();
  bool _isLoading = false;
  String? _errorMessage;
  String? _paymentUrl;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get paymentUrl => _paymentUrl;

  /// Purchases a ticket and stores the payment URL or an error message.
  Future<void> purchaseTicket({
    required String userId,
    required String eventId,
    required String cost,
    required String section,
    required String seat,
    required String authToken,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      _paymentUrl = await _ticketService.purchaseTicket(
        userId: userId,
        eventId: eventId,
        cost: cost,
        section: section,
        seat: seat,
        token: authToken, // Pass the token correctly
      );
      _errorMessage = null;
    } catch (error) {
      _errorMessage = error.toString();
      _paymentUrl = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Verifies the payment and saves the ticket. Stores an error message if it fails.
  Future<void> verifyPaymentAndSaveTicket({
    required String paymentId,
    required String userId,
    required String eventId,
    required double cost,
    required String section,
    required String seat,
    required String authToken,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _ticketService.verifyPaymentAndSaveTicket(
        paymentId: paymentId,
        userId: userId,
        eventId: eventId,
        cost: cost,
        section: section,
        seat: seat,
        authToken: authToken,
      );
      _errorMessage = null;
    } catch (error) {
      _errorMessage = error.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Resets the payment URL and error message (useful when reusing the provider).
  void reset() {
    _paymentUrl = null;
    _errorMessage = null;
    notifyListeners();
  }
}
