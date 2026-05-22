
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn/bloc_event/auth/verify_otp/verify_otp_event.dart';
import 'package:learn/bloc_event/auth/verify_otp/verify_otp_state.dart';
import '../../../model/auth/verify_otp_request.dart';
import '../../../repository/auth_repository.dart';

class VerifyOtpBloc extends Bloc<VerifyOtpEvent, VerifyOtpState> {
  final AuthRepository repository =
  AuthRepository();

  VerifyOtpBloc() : super(VerifyOTPInitialState()) {
    // ✅ LOGIN EVENT
    on<VerifyOtpEvent>(

          (event, emit) async {

        try {

          // ✅ Loading State
          emit(VerifyOTPLoadingState());

          // ✅ Request Model
          VerifyOtpRequest request =
          VerifyOtpRequest(
            mobile: event.mobile,
            otp: event.otp,
          );

          // ✅ API Call
          final response =
          await repository.verifyOtp(
            request,
          );

          // ✅ Success
          if (response.status == true) {

            emit(
              VerifyOTPSuccessState(response),
            );

          } else {

            // ✅ Error From API
            emit(
              VerifyOTPErrorState(
                response.message ??
                    "Something went wrong",
              ),
            );
          }

        } catch (e) {

          // ✅ Exception Handling
          emit(
            VerifyOTPErrorState(
              e.toString(),
            ),
          );
        }
      },
    );

  }
}