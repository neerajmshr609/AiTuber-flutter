// ignore_for_file: unused_field

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:models/models.dart';
import 'package:repository_authentication/authentication.repository.dart';

import 'request.change.pasword.cubit.state.dart';

class RequestChangePasswordCubit
    extends Cubit<RequestChangePasswordCubitState> {
  final GlobalKey<FormState> keyFrom = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final AuthenticationRepository authenticationRepository;

  RequestChangePasswordCubit(this.authenticationRepository)
      : super(RequestChangePasswordCubitState.empty);

  bool checkForm() {
    return keyFrom.currentState?.validate() ?? false;
  }

  void updateEmail(String email) {
    emit(state.copyWith(email: email));
  }

  Future<ResponseModel<bool>> senMailChangePass({required String email}) async {
    var token = await MySharedPreferences.getToken();
    return await authenticationRepository.senMailChangePass(
        email: email, token: token);
  }
}
