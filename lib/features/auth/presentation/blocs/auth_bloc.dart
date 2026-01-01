import 'package:asood/core/constants/constants.dart';
import 'package:asood/core/helper/secure_storage.dart';
import 'package:bloc/bloc.dart';

import 'package:asood/core/http_client/api_status.dart';
import 'package:asood/features/auth/domain/repository/auth_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'auth_event.dart';
part 'auth_state.dart';

extension EitherX<L, R> on Either<L, R> {
  R asRight() => (this as Right).value; //
  L asLeft() => (this as Left).value;
}

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;
  AuthBloc({required this.authRepository}) : super(AuthState.initial()) {
    on<SendOtp>((event, emit) async {
      var instance = await SharedPreferences.getInstance();
      instance.setString(Keys.phone, event.phone);
      await _sendOtp(event, emit);
    });
    on<ToggleTermsCheckboxEvent>((event, emit) {
      emit(state.copyWith(termStatus: event.isClicked ? true : false));
    });
    on<Logout>((event, emit) {});
    on<VerifyOtp>((event, emit) async {
      await _verifyOtp(event, emit);
    });
  }

  //send otp
  _sendOtp(event, emit) async {
    emit(state.copyWith(phoneNumber: event.phone, status: AuthStatus.loading));
    try {
      var res = await authRepository.sendCode(event.phone);
      if (res is Success) {
        emit(state.copyWith(status: AuthStatus.success));
      } else if (res is Failure) {
        emit(
          state.copyWith(
            status: AuthStatus.error,
            error: res.errorResponse.toString(),
          ),
        );
      }
    } catch (e) {
      emit(state.copyWith(status: AuthStatus.error, error: e.toString()));
    }
  }

  //verify otp
  _verifyOtp(event, emit) async {
    emit(state.copyWith(status: AuthStatus.loading));
    try {
      var res = await authRepository.verifyCode(event.phone, event.otp);
      if (res is Success) {
        var json = res.response?.asLeft();
        SecureStorage.writeSecureStorage('token', json?["data"]["token"] ?? "");

        emit(state.copyWith(status: AuthStatus.success));
      } else if (res is Failure) {
        emit(
          state.copyWith(
            status: AuthStatus.error,
            error: res.errorResponse.toString(),
          ),
        );
      }
    } catch (e) {
      emit(state.copyWith(status: AuthStatus.error, error: e.toString()));
    }
  }
}
