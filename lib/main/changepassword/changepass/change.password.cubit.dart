// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:models/models.dart';
import 'package:repository_authentication/authentication.repository.dart';

import 'change.password.cubit.state.dart';

class ChangePasswordCubit extends Cubit<ChangePasswordCubitState> {
  final GlobalKey<FormState> keyFrom = GlobalKey<FormState>();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final AuthenticationRepository authenticationRepository;

  ChangePasswordCubit(this.authenticationRepository)
      : super(ChangePasswordCubitState.empty);

  get validatorConfirmPass => (String? text) {
        if (text == null || text.isEmpty) {
          return MyString.notNul;
        }
        if (text.length < 8 || text.length > 32) {
          return MyString.passNotLong;
        }
        if (passwordController.text != text) {
          return MyString.passNotSame;
        }
        return null;
      };

  bool checkForm() {
    return keyFrom.currentState?.validate() ?? false;
  }

  Future<ResponseModel<bool>> changePassword(
      {required String pass, required String passConfirm}) async {
    var token = await MySharedPreferences.getToken();
    return await authenticationRepository.changePassword(
        token: token, pass: pass, passConfirm: passConfirm);
  }
}
