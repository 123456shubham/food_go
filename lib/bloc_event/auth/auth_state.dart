import 'package:learn/model/auth/send_otp_response.dart';

abstract class AuthState {

}

class LoginInitialState extends AuthState{

}

class LoginLoadingState extends AuthState{}

class LoginSuccessState extends AuthState{
  // String token="";
  // LoginSuccessState(this.token);

  // final String message;
  final SendOtpResponse sendOtpResponse;
  LoginSuccessState(this.sendOtpResponse);
}

class LoginErrorState extends AuthState{
  final String error;
  LoginErrorState(this.error);
}