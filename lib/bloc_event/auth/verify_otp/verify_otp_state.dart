import '../../../model/auth/verify_otp_response.dart';

abstract class VerifyOtpState {

}

class VerifyOTPInitialState extends VerifyOtpState{

}

class VerifyOTPLoadingState extends VerifyOtpState{

}

class VerifyOTPSuccessState extends VerifyOtpState{

  final VerifyOtpResponse verifyOtpResponse;
  VerifyOTPSuccessState(this.verifyOtpResponse);
}
class VerifyOTPErrorState extends VerifyOtpState{

  final String error;
  VerifyOTPErrorState(this.error);
}