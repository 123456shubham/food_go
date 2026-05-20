abstract class AuthEvent {

}

class LoginEvent extends AuthEvent{
  final String mobile;
  final String role;

  LoginEvent({
    required this.mobile,
    required this.role,
  });
}
