// ignore_for_file: public_member_api_docs, sort_constructors_first, deprecated_member_use
import 'dart:io';

import 'package:amcolab_twitter_login/flutter_twitter_login.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:models/models.dart';
import 'package:repository_authentication/authentication.repository.dart';
import 'package:url_launcher/url_launcher.dart';

import 'login.cubit.state.dart';

class LoginCubit extends Cubit<LoginCubitState> {
  final AuthenticationRepository _authenticationRepository;
  final GlobalKey<FormState> keyFrom = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  LoginCubit({required AuthenticationRepository authenticationRepository})
      : _authenticationRepository = authenticationRepository,
        super(LoginCubitState(
            status: LoginStatus.initial, responseModel: ResponseModel()));

  bool checkForm() {
    return keyFrom.currentState?.validate() ?? false;
  }

  Future<ResponseModel<UserModel>> loginById(
      {required String email, required String pass}) async {
    return await _authenticationRepository.logInWithEmailAndPassword(
        email: email, password: pass);
  }

  checkAccountSns(SnsLogin snsLogin) async {
    var responseLoginSns = await _authenticationRepository.loginBySns(snsLogin);
    handleResponseLoginSns(responseLoginSns);
  }

  handleResponseLoginSns(
      ResponseModel<ResponseCheckLoginSns> responseLoginSns) async {
    if (responseLoginSns.response != null) {
      if (responseLoginSns.response?.type == TypeLoginSns.register) {
        emit(state.copyWith(
            status: LoginStatus.register, responseModel: responseLoginSns));
      } else if (responseLoginSns.response?.type == TypeLoginSns.login) {
        emit(state.copyWith(status: LoginStatus.login));
      }
    } else if (responseLoginSns.errorModel != null) {
      emit(state.copyWith(
          status: LoginStatus.error, responseModel: responseLoginSns));
    }
  }

  void loginSns(SnsLogin snsLogin) async {
    emit(state.copyWith(status: LoginStatus.loading));
    if (snsLogin == SnsLogin.twitter) {
      try {
        if (Platform.isAndroid) {
          final TwitterLogin twitterLogin = TwitterLogin(
            consumerKey: ConstKeyModel.apiKeyTwitter,
            consumerSecret: ConstKeyModel.apiSecretKeyTwitter,
          );
          final TwitterLoginResult result = await twitterLogin.authorize();
          String newMessage;

          switch (result.status) {
            case TwitterLoginStatus.loggedIn:
              loginSnsAfterOpenAppTwitter(ProfileSnsModel(
                  uid: result.session?.userId, snsLogin: snsLogin.text));
              newMessage = 'Logged in! username: ${result.session?.username}';
              break;
            case TwitterLoginStatus.cancelledByUser:
              print(result.errorMessage);
              newMessage = 'Login cancelled by user.';
              break;
            case TwitterLoginStatus.error:
              checkAccountSns(snsLogin);
              newMessage = 'Login error: ${result.errorMessage}';
              break;
          }
        } else {
          var isSuccess = await launch(ConstKeyModel.urlOpenAppTwitter);
          if (isSuccess) {
            emit(state.copyWith(status: LoginStatus.initial));
          } else {
            checkAccountSns(snsLogin);
          }
        }
      } catch (e) {
        print("Loi: $e");
        checkAccountSns(snsLogin);
      }
    } else {
      checkAccountSns(snsLogin);
    }
  }

  void loginSnsAfterOpenAppTwitter(ProfileSnsModel profileSnsModel) async {
    var responseLoginSns = await _authenticationRepository
        .loginBySnsAfterOpenAppTwitter(profileSnsModel);
    handleResponseLoginSns(responseLoginSns);
  }
}

String extractTokenTwitter(String inputString) {
  List<String> keyValuePairs = inputString.split('&');
  for (String pair in keyValuePairs) {
    List<String> parts = pair.split('=');

    if (parts.length == 2 && parts[0] == 'token') {
      String token = parts[1];
      List<String> listValueToken = token.split("-");
      if (listValueToken.first.isNotEmpty) return listValueToken.first;
    }
  }

  return "";
}
