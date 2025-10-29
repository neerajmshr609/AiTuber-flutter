// ignore_for_file: unused_field

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:models/models.dart';
import 'package:repository_authentication/authentication.repository.dart';

import 'change.password.verify.code.cubit.state.dart';

class ChangePasswordVerifyCodeCubit
    extends Cubit<ChangePasswordVerifyCodeState> {
  final AuthenticationRepository authenticationRepository;

  ChangePasswordVerifyCodeCubit(this.authenticationRepository)
      : super(ChangePasswordVerifyCodeState.empty);
  void updateCode(String code) {
    emit(state.copyWith(code: code));
  }

  Future<ResponseModel<bool>> sendCodeChangePass({required String code}) async {
    var token = await MySharedPreferences.getToken();
    return await authenticationRepository.sendCodeChangePassCode(
        token: token, code: code);
  }
}
