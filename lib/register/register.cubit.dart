// ignore_for_file: public_member_api_docs, sort_constructors_first, unrelated_type_equality_checks
import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:models/models.dart';
import 'package:repository_authentication/authentication.repository.dart';

import 'register.cubit.state.dart';
import 'snsregister/sns.register.cubit.dart';
import 'stepone/stepone.cubit.dart';
import 'steptwo/component/layout.step.two.dart';
import 'steptwo/steptwo.cubit.dart';

class RegisterCubit extends Cubit<RegisterCubitState> {
  CacheRegisterModel? dataCacheRegister;
  String? email;
  final AuthenticationRepository _authenticationRepository;
  RegisterCubit({required AuthenticationRepository authenticationRepository})
      : _authenticationRepository = authenticationRepository,
        super(const RegisterCubitState(currentPage: 0));

  void goStepTwo(CacheRegisterModel cacheRegisterModel) {
    dataCacheRegister = cacheRegisterModel;
    emit(const RegisterCubitState(currentPage: 1));
  }

  void goBackOne() {
    MySharedPreferences.cleanCacheRegister();
    emit(const RegisterCubitState(currentPage: 0));
  }

  updateCacheRegister(CacheRegisterModel dataCacheRegister) {
    dataCacheRegister = dataCacheRegister;
  }

  Future<ResponseModel<ResponseStatusModel>> register(
      SteponeCubit formOne, SteptwoCubit formTwo) async {
    String avatarPath = "";
    if (formTwo.state.typeFileAvatar == TypeFileAvatar.file) {
      var file = await formTwo.state.avatarFile?.file;
      if (file != null) {
        avatarPath = await uploadImage(file: file) ?? "";
      }
    }

    if (formTwo.state.typeFileAvatar == TypeFileAvatar.url) {
      avatarPath = formTwo.state.avatarUrl ?? "";
    }

    return await _authenticationRepository.register(
      email: formOne.emailController.text,
      password: formOne.passwordController.text,
      passwordConfirmation: formOne.confirmPasswordController.text,
      nickName: formTwo.nameController.text,
      readConvention: formTwo.nameReadController.text,
      avatarPath: avatarPath,
      birthDay: formTwo.state.date,
      gender: formTwo.state.gender,
    );
  }

  Future<String?> uploadImage({required File file}) async {
    return await _authenticationRepository.uploadImage(file: file);
  }

  Future<ResponseModel<UserModel>> registerSns(
      SnsRegisterCubit snsRegisterCubit) async {
    String avatarPath = "";
    if (snsRegisterCubit.state.typeFileAvatar == TypeFileAvatar.file) {
      var file = await snsRegisterCubit.state.avatarFile?.file;
      if (file != null) {
        avatarPath = await uploadImage(file: file) ?? "";
      }
    }
    if (snsRegisterCubit.state.typeFileAvatar == TypeFileAvatar.url) {
      avatarPath = snsRegisterCubit.state.avatarUrl ?? "";
    }

    return await _authenticationRepository.registerSns(
      uid: snsRegisterCubit.profileSnsModel.uid ?? "",
      snsLogin: snsRegisterCubit.profileSnsModel.snsLogin,
      nickName: snsRegisterCubit.nameController.text,
      avatarPath: avatarPath,
      birthDay: snsRegisterCubit.state.date,
      gender: snsRegisterCubit.state.gender,
      readConvention: snsRegisterCubit.nameReadController.text,
    );
  }
}
