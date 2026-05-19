
import '../model/auth/send_otp_request.dart';
import '../model/auth/send_otp_response.dart';
import '../service/ApiService.dart';

class AuthRepository {

  final ApiService apiService =
  ApiService();

  Future<SendOtpResponse> sendOtp(
      SendOtpRequest request,
      ) async {

    final response =
    await apiService.sendOtp(
      request.toJson(),
    );

    return SendOtpResponse.fromJson(
      response.data,
    );
  }
}