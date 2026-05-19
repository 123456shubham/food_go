abstract class AuthEvent {

}

class LoginEvent extends AuthEvent{
  final String mobile;
  final String role;

  LoginEvent({
    required this.mobile,
    required this.role,
  });
}

class VerifyOtpEvent extends AuthEvent{
  String mobileNumber="";
  String otp="";
  VerifyOtpEvent(this.mobileNumber,this.otp);
}