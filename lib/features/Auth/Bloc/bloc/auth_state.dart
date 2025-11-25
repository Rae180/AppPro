part of 'auth_bloc.dart';

sealed class AuthState {}

final class AuthInitial extends AuthState {}

final class LoginLoading extends AuthState {}

final class SignUpLoading extends AuthState {}

final class SignUpSuccess extends AuthState {}

final class LoginSuccess extends AuthState {}

final class OtpLoading extends AuthState {}

final class OtpSuccess extends AuthState {}

final class LoginError extends AuthState {
  final String message;

  LoginError({required this.message});
}

final class SignUpError extends AuthState {
  final String message;

  SignUpError({required this.message});
}

final class OtpError extends AuthState {
  final String message;

  OtpError({required this.message});
}
