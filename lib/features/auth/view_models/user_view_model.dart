import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sabeel/features/auth/model/user_dto.dart';
import 'package:sabeel/services/auth_service.dart';
import '../model/sign_up_dto.dart';
import '../model/auth_response.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:mime/mime.dart';
import 'package:http_parser/http_parser.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  bool _isLoading = false;
  AuthResponse? _authResponse;
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: <String>[
      'email',
      'profile',
      'openid',
    ],
  );
  String _userName = "User";
  String _token = "";
  String _userId = ""; // Store the UUID here

  bool get isLoading => _isLoading;
  AuthResponse? get authResponse => _authResponse;
  String get userName => _userName;
  String get token => _token;
  String get userId => _userId;
  UserDto? get currentUser => _currentUser;

  UserDto? _currentUser;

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

 Future<void> setTokenAndUserId(String token, String userId) async {
    _token = token;
    _userId = userId;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
    await prefs.setString('userId', userId);

    //print("Token set: $_token"); // Debug: Print token when it is set
    //print("User ID set: $_userId"); // Debug: Print userId when it is set

    // Now that both are set, load the current user
    await loadCurrentUser();
  }

  Future<void> setUserId(String userId) async {
    _userId = userId;
    print("User ID set: $_userId"); // Debugging line
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userId', userId);
  }

  Future<void> loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('token') ?? "";
    _userId = prefs.getString('userId') ?? "";

    //print("Loaded token: $_token"); // Debug: Print loaded token
    //print("Loaded userId: $_userId"); // Debug: Print loaded userId

    if (_token.isNotEmpty && _userId.isNotEmpty) {
      await loadCurrentUser();
    } else {
      //print("Token or userId is empty, cannot load user");
    }
  }
 Future<void> loadCurrentUser() async {
    if (_token.isNotEmpty && _userId.isNotEmpty) {
      //print("Loading current user with token: $_token and userId: $_userId"); // Debug: Print token and userId before loading user
      UserDto? user = await _authService.getCurrentUser(_token, _userId);
      if (user != null) {
        _currentUser = user;
        //print("User loaded: ${user.firstName} ${user.lastName}"); // Debug: Print user name after loading
        notifyListeners();
      } else {
        //print("Failed to load user");
      }
    } else {
      //print("Token or userId is empty, cannot load user");
    }
  }


  Future<void> login(String email, String password, bool rememberMe) async {
  _isLoading = true;
  notifyListeners();

  try {
    _authResponse = await _authService.login(email, password);

    if (_authResponse != null && _authResponse?.error == null) {
      String token = _authResponse?.token ?? '';
      String userId = '';

      if (token.isNotEmpty) {
        // Decode the token to extract the user ID (UUID)
        Map<String, dynamic> decodedToken = JwtDecoder.decode(token);
        userId = decodedToken['sub'] ?? ''; // Adjust the key based on your token's payload

        if (userId.isNotEmpty) {
          await setTokenAndUserId(token, userId); // Set both token and userId together
        } else {
         // print('Failed to extract userId from token.');
        }
      } else {
        //print('Login was successful, but token is missing.');
      }

      if (rememberMe) {
        await _saveUserData(email, password);
      }
    }
  } catch (error) {
    //print("Login error: $error");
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
    await prefs.remove('userId'); // Clear the stored UUID
  }

  Future<void> activateAccount(String code) async {
    _isLoading = true;
    notifyListeners();

    try {
      _authResponse = await _authService.activateAccount(code);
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
    // Step 1: Authenticate with Google and get ID token
    final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

    if (googleUser != null) {
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      // Step 2: Send ID token to your backend for validation and JWT issuance
      final response = await http.post(
        Uri.parse('http://10.0.2.2:8080/oauth2/authorization/google'), // Ensure this endpoint is correct
        headers: {
          'Authorization': 'Bearer ${googleAuth.idToken}', // ID token from Google
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        // Step 3: Handle the JWT from the backend
        _authResponse = AuthResponse.fromJson(jsonDecode(response.body));

        // Extract token and userId from the backend response
        String token = _authResponse?.token ?? '';
        if (token.isNotEmpty) {
          Map<String, dynamic> decodedToken = JwtDecoder.decode(token);
          String userId = decodedToken['id'] ?? ''; // Adjust based on your token's structure

          if (userId.isNotEmpty) {
            await setTokenAndUserId(token, userId); // Save token and userId for future use
          }
        }
      } else {
        _authResponse = AuthResponse(error: 'Failed to sign in with Google: ${response.statusCode}');
      }
    } else {
      _authResponse = AuthResponse(error: 'Google sign-in was aborted or failed.');
    }
  } catch (error) {
    //print("Google Sign-In Error: $error");
    _authResponse = AuthResponse(error: error.toString());
  } finally {
    _isLoading = false;
    notifyListeners();
  }
}



  Future<void> updateUserProfile({
    required String firstName,
    required String lastName,
    required String email,
    required String phoneNumber,
    required String skills, // Ensure the additional fields are covered
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      // Assuming _currentUser is not null after login/signup
      if (_currentUser != null) {
        final updatedUser = UserDto(
          id: _currentUser!.id,
          email: email,
          firstName: firstName,
          lastName: lastName,
          phoneNumber: phoneNumber,
          roles: _currentUser!.roles,
          skills: skills,
        );

        final success = await _authService.updateUserProfile(updatedUser, _token);
        if (success) {
          _currentUser = updatedUser;  // Update local user data
          _userName = "$firstName $lastName"; // Optionally update displayed user name
          notifyListeners();
        } else {
          //print("Failed to update profile");
        }
      }
    } catch (error) {
      print("Error updating profile: $error");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

   Future<void> uploadResume(File resumeFile) async {
    try {
      final mimeTypeData = lookupMimeType(resumeFile.path, headerBytes: [0xFF, 0xD8])?.split('/');
      final uri = Uri.parse('http://10.0.2.2:8080/api/v1/users/upload-resume');
      final request = http.MultipartRequest('POST', uri);

      request.headers['Authorization'] = 'Bearer $_token';

      request.files.add(
        await http.MultipartFile.fromPath(
          'file',
          resumeFile.path,
          contentType: MediaType(mimeTypeData![0], mimeTypeData[1]),
        ),
      );

      final response = await request.send();
      if (response.statusCode == 200) {
       // print('Resume uploaded successfully');
      } else {
       // print('Failed to upload resume');
      }
    } catch (e) {
      print('Exception occurred while uploading resume: $e');
    }
  }

  Future<void> uploadDiploma(File diplomaFile) async {
    try {
      final mimeTypeData = lookupMimeType(diplomaFile.path, headerBytes: [0xFF, 0xD8])?.split('/');
      final uri = Uri.parse('http://10.0.2.2:8080/api/v1/users/upload-diplom');
      final request = http.MultipartRequest('POST', uri);

      request.headers['Authorization'] = 'Bearer $_token';

      request.files.add(
        await http.MultipartFile.fromPath(
          'file',
          diplomaFile.path,
          contentType: MediaType(mimeTypeData![0], mimeTypeData[1]),
        ),
      );

      final response = await request.send();
      if (response.statusCode == 200) {
        print('Diploma uploaded successfully');
      } else {
        print('Failed to upload diploma');
      }
    } catch (e) {
      print('Exception occurred while uploading diploma: $e');
    }
  }

  Future<File?> downloadUserFile(String fileName) async {
    try {
      final uri = Uri.parse('http://10.0.2.2:8080/api/v1/users/downloadartFileCv/$fileName');
      final response = await http.get(uri, headers: {'Authorization': 'Bearer $_token'});

      if (response.statusCode == 200) {
        final bytes = response.bodyBytes;
        final tempDir = await getTemporaryDirectory();
        final file = File('${tempDir.path}/$fileName');
        return await file.writeAsBytes(bytes);
      } else {
        print('Failed to download file');
        return null;
      }
    } catch (e) {
      print('Exception occurred while downloading file: $e');
      return null;
    }
  }
}
