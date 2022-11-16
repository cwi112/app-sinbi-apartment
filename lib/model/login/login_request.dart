class LoginRequest {
  String username;
  String password;

  LoginRequest(
      this.username,
      this.password
      );

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['username'] = this.username;
    data['password'] = this.password;

    return data;
  }
}