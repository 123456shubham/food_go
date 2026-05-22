abstract class VerifyEvent {

}

class VerifyOtpEvent extends VerifyEvent{

   final String mobile;
   final String otp;

  VerifyOtpEvent({
    required this.mobile,
    required this.otp,
  });
}
