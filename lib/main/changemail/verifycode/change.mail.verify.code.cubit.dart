// ignore_for_file: unused_field

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:models/models.dart';
import 'package:repository_authentication/authentication.repository.dart';

import 'change.mail.verify.code.cubit.state.dart';

class ChangeMailVerifyCodeCubit extends Cubit<ChangeMailVerifyCodeState> {
  final AuthenticationRepository authenticationRepository;

  ChangeMailVerifyCodeCubit(this.authenticationRepository)
      : super(ChangeMailVerifyCodeState.empty);
  void updateCode(String code) {
    emit(state.copyWith(code: code));
  }

  Future<ResponseModel<bool>> sendCodeChangeMail({required String code}) async {
    var token = await MySharedPreferences.getToken();
    return await authenticationRepository.sendCodeChangeMailCode(
        token: token, code: code);
  }
}
