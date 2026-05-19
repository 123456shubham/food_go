import '../../model/auth/send_otp_request.dart';
import '../../repository/auth_repository.dart';
import 'auth_event.dart';
import 'auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


// class AuthBloc extends Bloc<AuthEvent,AuthState>{
//   AuthBloc():super(LoginInitialState()){
//     on<LoginEvent>((event,emit) async{
//       emit(LoginLoadingState());
//       await Future.delayed(Duration(seconds: 3));
//
//       String mobile=event.mobileNumber;
//
//       if(mobile=="8571056426"){
//         emit(LoginSuccessState());
//       }else{
//         emit(LoginErrorState("Invalid Mobile Number"));
//       }
//
//     });
//   }
// }


class AuthBloc extends Bloc<AuthEvent, AuthState> {

  final AuthRepository repository =
  AuthRepository();

  AuthBloc() : super(LoginInitialState()) {

    // ✅ LOGIN EVENT
    on<LoginEvent>(

          (event, emit) async {

        try {

          // ✅ Loading State
          emit(LoginLoadingState());

          // ✅ Request Model
          SendOtpRequest request =
          SendOtpRequest(
            mobile: event.mobile,
            role: event.role,
          );

          // ✅ API Call
          final response =
          await repository.sendOtp(
            request,
          );

          // ✅ Success
          if (response.status == true) {

            emit(
              LoginSuccessState(response),
            );

          } else {

            // ✅ Error From API
            emit(
              LoginErrorState(
                response.message ??
                    "Something went wrong",
              ),
            );
          }

        } catch (e) {

          // ✅ Exception Handling
          emit(
            LoginErrorState(
              e.toString(),
            ),
          );
        }
      },
    );
  }
}