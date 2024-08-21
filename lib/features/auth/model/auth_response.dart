class AuthResponse {
  final String? token;
  final String? message;
  final String? error;
  final String? status;
  final String? userId; 
  AuthResponse({this.token, this.message, this.error,this.status,this.userId});

  // Factory constructor to create an AuthResponse from a JSON map
  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      token: json['token'],
      message: json['message'],
      userId: json['userId'] as String?,
      error: json['error'],
      status: json['status'],
    );
  }

  // Method to convert AuthResponse to JSON, if needed
  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'message': message,
      'error': error,
      'status': status,
    };
  }
}
