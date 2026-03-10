import 'auth_event.dart';
import 'auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class AuthBloc extends Bloc<AuthEvent,AuthState>{
  AuthBloc():super(LoginInitialState()){
    on<LoginEvent>((event,emit) async{
      emit(LoginLoadingState());
      await Future.delayed(Duration(seconds: 3));

      String mobile=event.mobileNumber;

      if(mobile=="8571056426"){
        emit(LoginSuccessState());
      }else{
        emit(LoginErrorState("Invalid Mobile Number"));
      }

    });
  }
}