import 'package:learn/model/auth/send_otp_response.dart';

import '../../model/auth/verify_otp_response.dart';

abstract class AuthState {

}

class LoginInitialState extends AuthState{

}

class LoginLoadingState extends AuthState{}

class LoginSuccessState extends AuthState{
  final SendOtpResponse sendOtpResponse;
  LoginSuccessState(this.sendOtpResponse);
}

class LoginVerifyOtpState extends AuthState{
  final VerifyOtpResponse verifyOtpResponse;
  LoginVerifyOtpState(this.verifyOtpResponse);
}
class LoginErrorState extends AuthState{
  final String error;
  LoginErrorState(this.error);
}