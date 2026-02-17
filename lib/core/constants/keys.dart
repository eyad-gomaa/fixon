class Keys {
  static const String token = "token";
  static const String userId = "userId";
  static const String fcmToken = "fcmToken";
  static const String showOnboarding = "showOnboarding";
  static const String isGuest = "isGuest";
  static const String userType = "userType";
  static const String userData = "userData";
}

enum UserType {
  technician,
  client;

  static UserType fromName(String name) {
    switch (name) {
      case "mechanic":
        return UserType.technician;
      case "client":
        return UserType.client;
      default:
        throw Exception("Invalid user type");
    }
  }

  String get name {
    switch (this) {
      case UserType.technician:
        return "mechanic";
      case UserType.client:
        return "client";
    }
  }
}
