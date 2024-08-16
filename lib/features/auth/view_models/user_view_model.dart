import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sabeel/services/auth_service.dart';
import '../model/sign_up_dto.dart';
import '../model/auth_response.dart';
import 'package:http/http.dart' as http;


class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  bool _isLoading = false;
  AuthResponse? _authResponse;
    final GoogleSignIn _googleSignIn = GoogleSignIn(); // Initialize GoogleSignIn


  bool get isLoading => _isLoading;
  AuthResponse? get authResponse => _authResponse;

  Future<void> register(SignUpDto signUpDto) async {
    _isLoading = true;
    notifyListeners();

    try {
      _authResponse = await _authService.register(signUpDto);
    } catch (error) {
      _authResponse = AuthResponse(error: error.toString());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> login(String email, String password, bool rememberMe) async {
    _isLoading = true;
    notifyListeners();

    try {
      _authResponse = await _authService.login(email, password);
      
      if (_authResponse != null && _authResponse?.error == null) {
        if (rememberMe) {
          await _saveUserData(email, password);
        }
      }
    } catch (error) {
      _authResponse = AuthResponse(error: error.toString());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _saveUserData(String email, String password) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('email', email);
    await prefs.setString('password', password);
  }

  Future<void> loadUserData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String? email = prefs.getString('email');
    String? password = prefs.getString('password');

    if (email != null && password != null) {
      await login(email, password, true);
    }
  }

  Future<void> clearUserData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('email');
    await prefs.remove('password');
  }

  Future<void> activateAccount(String code) async {
    _isLoading = true;
    notifyListeners();

    try {
      _authResponse = await _authService.activateAccount(code);

      if (_authResponse != null && _authResponse?.error == null) {
       
      } else {
        // Handle failure (show error message, etc.)
      }
    } catch (error) {
      _authResponse = AuthResponse(error: error.toString());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }


   Future<void> sendResetPasswordCode(String email) async {
    _isLoading = true;
    notifyListeners();

    try {
      _authResponse = await _authService.sendResetPasswordCode(email);

      if (_authResponse != null && _authResponse?.error == null) {
        // Handle success, e.g., notify the user that the code was sent
      } else {
        // Handle failure, e.g., show an error message
      }
    } catch (error) {
      _authResponse = AuthResponse(error: error.toString());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

   Future<void> resetPassword(String code, String password, String confirmPassword) async {
    _isLoading = true;
    notifyListeners();

    try {
      _authResponse = await _authService.resetPassword(code, password, confirmPassword);

      if (_authResponse != null && _authResponse?.error == null) {
        // Handle success (e.g., navigate to sign-in page)
      } else {
        // Handle failure (e.g., show error message)
      }
    } catch (error) {
      _authResponse = AuthResponse(error: error.toString());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> changePassword(String oldPassword, String newPassword, String confirmPassword) async {
    _isLoading = true;
    notifyListeners();

    try {
      _authResponse = await _authService.changePassword(oldPassword, newPassword, confirmPassword);

      if (_authResponse != null && _authResponse?.error == null) {
        // Handle success (e.g., show success message)
      } else {
        // Handle failure (e.g., show error message)
      }
    } catch (error) {
      _authResponse = AuthResponse(error: error.toString());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }



  Future<void> signInWithGoogle() async {
    _isLoading = true;
    notifyListeners();

    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

      if (googleUser != null) {
        final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

        final response = await http.post(
          Uri.parse('http://10.0.2.2:8080/oauth2/authorization/google'), // Update with your backend URL
          headers: {'Authorization': 'Bearer ${googleAuth.idToken}'},
        );

        if (response.statusCode == 200) {
          _authResponse = AuthResponse.fromJson(jsonDecode(response.body));
          // Save user data, token etc., if required
        } else {
          _authResponse = AuthResponse(error: 'Failed to sign in with Google: ${response.statusCode}');
        }
      }
    } catch (error) {
      _authResponse = AuthResponse(error: error.toString());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}


