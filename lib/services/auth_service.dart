import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:sabeel/features/auth/model/auth_response.dart';
import 'package:sabeel/features/auth/model/sign_up_dto.dart';
import 'package:sabeel/features/auth/model/user_dto.dart';

class AuthService {
  final String baseUrl = 'http://10.0.2.2:8080/auth'; 
  final String baseUrlUser = 'http://10.0.2.2:8080/api/v1/users';

  Future<AuthResponse> register(SignUpDto signUpDto) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/register'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(signUpDto.toJson()),
      ).timeout(const Duration(seconds: 10)); 

      if (response.statusCode == 200) {
        return AuthResponse.fromJson(jsonDecode(response.body));
      } else {
        return AuthResponse(error: 'Failed to register: ${response.statusCode}');
      }
    } on SocketException {
      return AuthResponse(error: 'Network error. Please check your connection.');
    } on TimeoutException {
      return AuthResponse(error: 'Request timed out. Please try again.');
    } catch (e) {
      return AuthResponse(error: 'An error occurred: $e');
    }
  }

  Future<AuthResponse> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      ).timeout(const Duration(seconds: 10)); 

      if (response.statusCode == 200) {
        return AuthResponse.fromJson(jsonDecode(response.body));
      } else {
        return AuthResponse(error: 'Failed to login: ${response.statusCode}');
      }
    } on SocketException {
      return AuthResponse(error: 'Network error. Please check your connection.');
    } on TimeoutException {
      return AuthResponse(error: 'Request timed out. Please try again.');
    } catch (e) {
      return AuthResponse(error: 'An error occurred: $e');
    }
  }

  Future<AuthResponse> activateAccount(String code) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/activate-account/$code'),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        if (response.body.isNotEmpty) {
          return AuthResponse.fromJson(jsonDecode(response.body));
        } else {
          return AuthResponse(
            status: "success",
            message: "Account activated successfully",
          );
        }
      } else {
        return AuthResponse(error: 'Failed to activate account: ${response.statusCode}');
      }
    } on SocketException {
      return AuthResponse(error: 'Network error. Please check your connection.');
    } on TimeoutException {
      return AuthResponse(error: 'Request timed out. Please try again.');
    } catch (e) {
      return AuthResponse(error: 'An error occurred: $e');
    }
  }

  Future<AuthResponse> sendResetPasswordCode(String email) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/send-reset-password-code?email=$email'),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        if (response.body.isNotEmpty) {
          return AuthResponse.fromJson(jsonDecode(response.body));
        } else {
          return AuthResponse(status: "success", message: "Reset password email sent successfully.");
        }
      } else {
        return AuthResponse(error: 'Failed to send reset password code: ${response.statusCode}');
      }
    } on SocketException {
      return AuthResponse(error: 'Network error. Please check your connection.');
    } on TimeoutException {
      return AuthResponse(error: 'Request timed out. Please try again.');
    } catch (e) {
      return AuthResponse(error: 'An error occurred: $e');
    }
  }

  Future<AuthResponse> resetPassword(String code, String password, String confirmPassword) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/reset-password'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'code': code,
          'password': password,
          'confirmPassword': confirmPassword,
        }),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        return AuthResponse(status: "success", message: "Password reset successfully.");
      } else {
        return AuthResponse(error: 'Failed to reset password: ${response.statusCode}');
      }
    } on SocketException {
      return AuthResponse(error: 'Network error. Please check your connection.');
    } on TimeoutException {
      return AuthResponse(error: 'Request timed out. Please try again.');
    } catch (e) {
      return AuthResponse(error: 'An error occurred: $e');
    }
  }

  Future<AuthResponse> changePassword(String oldPassword, String newPassword, String confirmPassword) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/change-password'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'oldPassword': oldPassword,
          'newPassword': newPassword,
          'confirmPassword': confirmPassword,
        }),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        return AuthResponse(status: "success", message: "Password changed successfully.");
      } else {
        return AuthResponse(error: 'Failed to change password: ${response.statusCode}');
      }
    } on SocketException {
      return AuthResponse(error: 'Network error. Please check your connection.');
    } on TimeoutException {
      return AuthResponse(error: 'Request timed out. Please try again.');
    } catch (e) {
      return AuthResponse(error: 'An error occurred: $e');
    }
  }

Future<UserDto?> getCurrentUser(String token, String userId) async {
  try {
    final response = await http.get(
      Uri.parse('$baseUrlUser/$userId'), 
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(const Duration(seconds: 20));

    print('Response status code: ${response.statusCode}');
    print('Response body: ${response.body}');

    if (response.statusCode == 200) {
      return UserDto.fromJson(jsonDecode(response.body));
    } else {
      print('Error: ${response.statusCode} - ${response.reasonPhrase}');
      return null;
    }
  } catch (e) {
    print('Exception occurred: $e');
    return null;
  }
}


  Future<bool> updateUserProfile(UserDto userDto, String token) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrlUser/update/${userDto.id}'), // Ensure the URL contains the user ID
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(userDto.toJson()),
      ).timeout(const Duration(seconds: 20)); 

      return response.statusCode == 200;
    } catch (e) {
      print('Error updating profile: $e');
      return false;
    }
  }


}
