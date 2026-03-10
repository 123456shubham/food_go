abstract class AuthState {

}

class LoginInitialState extends AuthState{

}

class LoginLoadingState extends AuthState{}

class LoginSuccessState extends AuthState{
  // String token="";
  // LoginSuccessState(this.token);
}

class LoginErrorState extends AuthState{
  String message="";
  LoginErrorState(this.message);
}