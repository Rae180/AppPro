import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:start/core/api_service/base_Api_service.dart';
import 'package:start/core/api_service/base_repo.dart';
import 'package:start/core/constants/api_consts.dart';
import 'package:start/core/errors/failures.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final BaseApiService client;
  AuthBloc({required this.client}) : super(AuthInitial()) {
    on<VerifyOtpEvent>((event, emit) async {
      emit(OtpLoading());

      final response = await BaseRepo.repoRequest(request: () async {
        return await client.postRequest(
          url: ApiConstants.otpApi,
          jsonBody: {
            "user_id": event.userId,
            "otp": event.otp,
          },
        );
      });

      await response.fold(
        (f) async => emit(_mapFailureToState(f)),
        (responseData) async {
          final token = responseData['token'] as String;
          final user = responseData['user'];

          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('token', token);
          await prefs.setString('user_id', user['id'].toString());
          await prefs.setString('user_name', user['name']);
          await prefs.setString('user_email', user['email']);

          print("OTP verified, token saved: $token");
          emit(OtpSuccess());
        },
      );
    });
    on<SignUpEvent>((event, emit) async {
      emit(SignUpLoading());
      final response = await BaseRepo.repoRequest(request: () async {
        return await client.postRequest(
          url: ApiConstants.register,
          jsonBody: {
            "name": event.name,
            "email": event.email,
            "password": event.password,
          },
        );
      });

      await response.fold(
        (f) async => emit(_mapFailureToState(f)),
        (responseData) async {
          final user = responseData['user'];
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('user_id', user['id'].toString());
          await prefs.setString('user_name', user['name']);
          await prefs.setString('user_email', user['email']);

          print("User registered: ${user['email']}");
          emit(SignUpSuccess());
        },
      );
    });
    on<LoginEvent>((event, emit) async {
      emit(LoginLoading());
      final response = await BaseRepo.repoRequest(request: () async {
        return await client.postRequest(
            url: ApiConstants.login,
            jsonBody: {"email": event.email, "password": event.password});
      });
      await response.fold((f) async => emit(_mapFailureToState(f)),
          (responseData) async {
        final token = responseData['token'] as String;
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('token', token);
        print("token saved here : $token");
        emit(LoginSuccess());
      });
    });
  }
  _mapFailureToState(Failure f) {
    switch (f.runtimeType) {
      case OfflineFailure:
        return LoginError(message: 'No internet');
      case NetworkErrorFailure:
        return LoginError(message: (f as NetworkErrorFailure).message);
      default:
        return LoginError(message: 'Error');
    }
  }
}
