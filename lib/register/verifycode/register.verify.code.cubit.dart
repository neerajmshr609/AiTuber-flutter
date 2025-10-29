// ignore_for_file: unused_field

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:models/models.dart';
import 'package:repository_authentication/authentication.repository.dart';
import 'register.verify.code.state.dart';

class RegisterVerifyCodeCubit extends Cubit<RegisterVerifyCodeState> {
  final AuthenticationRepository authenticationRepository;

  RegisterVerifyCodeCubit(this.authenticationRepository)
      : super(RegisterVerifyCodeState.empty);
  void updateCode(String code) {
    emit(state.copyWith(code: code));
  }

  void updateEmail(String email) {
    emit(state.copyWith(email: email));
  }

  Future<ResponseModel<UserModel>> sendCode(
      {required String email, required String code}) async {
    return await authenticationRepository.sendCode(email: email, code: code);
  }
}
