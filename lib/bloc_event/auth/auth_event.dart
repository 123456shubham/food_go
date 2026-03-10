abstract class AuthEvent {

}

class LoginEvent extends AuthEvent{
  String mobileNumber="";
  LoginEvent(this.mobileNumber);
}

class VerifyOtpEvent extends AuthEvent{
  String mobileNumber="";
  String otp="";
  VerifyOtpEvent(this.mobileNumber,this.otp);
}