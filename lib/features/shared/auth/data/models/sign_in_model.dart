import 'package:dio/dio.dart';
import 'package:fixon/core/constants/keys.dart';

class SignInModel {
  String token;
  bool? isVerified;
  AuthUser user;

  SignInModel({required this.token, this.isVerified, required this.user});

  factory SignInModel.fromJson(Map<String, dynamic> json) {
    final body = json['body'] as Map<String, dynamic>;
    return SignInModel(
      token: body['token'],
      isVerified: body['is_verified'],
      user: AuthUser.fromJson(body['user']),
    );
  }

  Map<String, dynamic> toJson() {
    return {'token': token, 'is_verified': isVerified, 'user': user.toJson()};
  }
}

class AuthUser {
  int? id;
  String? name;
  String? email;
  String? phone;
  String? photo;
  UserType? type;
  AuthUser({this.id, this.name, this.email, this.phone, this.photo, this.type});

  factory AuthUser.fromJson(Map<String, dynamic> json) {
    return AuthUser(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      photo: json['profile_image'],
      type: json['type'] != null ? UserType.fromName(json['type']) : null,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'type': type?.name,
      'profile_image': photo,
    };
  }

  Future<FormData> toFormData() async {
    final data = {
      if (name != null) 'name': name,
      if (email != null) 'email': email,
      if (phone != null) 'phone': phone,
      if (photo != null) 'profile_image': await MultipartFile.fromFile(photo!),
      "_method": "PUT",
    };

    // Check if photo is a URL or a local file path
    final bool isPhotoUrl =
        photo != null &&
        (photo!.startsWith('http://') || photo!.startsWith('https://'));

    FormData formData = FormData.fromMap({
      ...data,
      // Only include photo as MultipartFile if it's a local file path
      // If it's a URL, include it as a string in the data map
      if (photo != null && !isPhotoUrl)
        "profile_image": await MultipartFile.fromFile(photo!),
      if (photo != null && isPhotoUrl) "profile_image": photo!,
    });

    return formData;
  }
}
