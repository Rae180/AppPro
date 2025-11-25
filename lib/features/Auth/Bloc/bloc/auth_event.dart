part of 'auth_bloc.dart';

sealed class AuthEvent {}

final class LoginEvent extends AuthEvent {
  final String email;
  final String password;

  LoginEvent({required this.email, required this.password});
}

final class SignUpEvent extends AuthEvent {
  final String name;
  final String email;
  final String password;

  SignUpEvent(
      {required this.name, required this.email, required this.password});
}

final class VerifyOtpEvent extends AuthEvent {
  final String userId;
  final String otp;

  VerifyOtpEvent({required this.otp, required this.userId});
}
