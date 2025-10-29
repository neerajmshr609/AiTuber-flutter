// ignore_for_file: unused_field

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:models/models.dart';
import 'package:repository_authentication/authentication.repository.dart';

import 'forgot.password.verify.code.cubit.state.dart';

class ForgotPasswordVerifyCodeCubit
    extends Cubit<ForgotPasswordVerifyCodeState> {
  final AuthenticationRepository authenticationRepository;

  ForgotPasswordVerifyCodeCubit(this.authenticationRepository)
      : super(ForgotPasswordVerifyCodeState.empty);
  void updateCode(String code) {
    emit(state.copyWith(code: code));
  }

  void updateEmail(String email) {
    emit(state.copyWith(email: email));
  }

  Future<ResponseModel<bool>> sendCodeForgotPass(
      {required String email, required String code}) async {
    return await authenticationRepository.sendCodeForgotPassCode(
        email: email, code: code);
  }
}
