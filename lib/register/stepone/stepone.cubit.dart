// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/validator/validator.dart';
import 'package:models/models.dart';

import 'stepone.cubit.state.dart';

class SteponeCubit extends Cubit<SteponeCubitState> {
  final GlobalKey<FormState> keyFrom = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final CacheRegisterModel? dataCacheRegister;
  SteponeCubit({this.dataCacheRegister})
      : super(const SteponeCubitState(status: SteponeStatus.initial)) {
    if (dataCacheRegister != null) {
      setCacheData();
    }
  }
  setCacheData() async {
    emailController.text = dataCacheRegister?.email ?? "";
    passwordController.text = dataCacheRegister?.password ?? "";
    confirmPasswordController.text = dataCacheRegister?.password ?? "";
    Future.delayed(const Duration(milliseconds: 500)).then(
        (value) => emit(state.copyWith(status: SteponeStatus.cacheRegister)));
  }

  get validatorPass => (String? text) {
        if (passwordController.text.isEmpty) {
          return MyString.notNul;
        }
        if (passwordController.text.length < 8 ||
            passwordController.text.length > 32) {
          return MyString.passNotLong;
        }
        return null;
      };
  get validatorConfirmPass => (String? text) {
        if (confirmPasswordController.text.isEmpty) {
          return MyString.notNul;
        }
        if (confirmPasswordController.text.length < 8 ||
            confirmPasswordController.text.length > 32) {
          return MyString.passNotLong;
        }
        if (passwordController.text != confirmPasswordController.text) {
          return MyString.passNotSame;
        }
        return null;
      };

  bool checkForm() {
    return keyFrom.currentState?.validate() ?? false;
  }

  String? validateEmail(String? text) {
    if (emailController.text.isEmpty) {
      return MyString.notNul;
    }
    if (!Validator.hexEmail.hasMatch(emailController.text)) {
      return MyString.notRight;
    }
    return null;
  }
}
