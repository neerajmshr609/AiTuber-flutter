// ignore_for_file: unused_field

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:models/models.dart';
import 'package:repository_authentication/authentication.repository.dart';

import 'forgot.pasword.cubit.state.dart';

class ForgotPasswordCubit extends Cubit<ForgotPasswordCubitState> {
  final GlobalKey<FormState> keyFrom = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final AuthenticationRepository authenticationRepository;

  ForgotPasswordCubit(this.authenticationRepository)
      : super(ForgotPasswordCubitState.empty);

  bool checkForm() {
    return keyFrom.currentState?.validate() ?? false;
  }

  void updateEmail(String email) {
    emit(state.copyWith(email: email));
  }

  Future<ResponseModel<bool>> senMailForgotPass({required String email}) async {
    return await authenticationRepository.senMailForgotPass(email: email);
  }
}
