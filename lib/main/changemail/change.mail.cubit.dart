// ignore_for_file: unused_field

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:models/models.dart';
import 'package:repository_authentication/authentication.repository.dart';

import 'change.mail.cubit.state.dart';

class ChangeMailCubit extends Cubit<ChangeMailCubitState> {
  final GlobalKey<FormState> keyFrom = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final AuthenticationRepository authenticationRepository;

  ChangeMailCubit(this.authenticationRepository)
      : super(ChangeMailCubitState.empty);

  bool checkForm() {
    return keyFrom.currentState?.validate() ?? false;
  }

  Future<ResponseModel<bool>> senMailNew({required String email}) async {
    var token = await MySharedPreferences.getToken();
    return await authenticationRepository.senMailNewForChangeMail(
        email: email, token: token);
  }
}
