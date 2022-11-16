class LoginResponse {
  int residentId;

  LoginResponse(
      this.residentId
      );

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      json['residentId']
    );
  }
}