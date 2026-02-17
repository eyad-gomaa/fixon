class SignUpErrors {
  List<String>? email;
  List<String>? password;
  List<String>? phone;

  SignUpErrors({this.email, this.password, this.phone});

  factory SignUpErrors.fromJson(Map<String, dynamic> json) {
    return SignUpErrors(
      email: json['email'] as List<String>?,
      password: json['password'] as List<String>?,
      phone: json['phone'] as List<String>?,
    );
  }

  Map<String, dynamic> toJson() {
    return {'email': email, 'password': password, 'phone': phone};
  }
}
