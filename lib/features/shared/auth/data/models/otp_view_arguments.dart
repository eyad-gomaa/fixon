class OtpViewArguments {
  final OtpViewType type;
  final String? phone;
  OtpViewArguments({required this.type, this.phone});
}

enum OtpViewType {
  forgetPassword,
  createAccount,
  verifyPhone,
  changePhoneNumber,
}
