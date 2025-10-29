// ignore_for_file: public_member_api_docs, sort_constructors_first, implementation_imports, depend_on_referenced_packages
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/convert/time.convert.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:models/models.dart';
import 'package:photo_manager/src/types/entity.dart';
import 'package:repository_authentication/authentication.repository.dart';

import 'account.cubit.state.dart';

class AccountCubit extends Cubit<AccountCubitState> {
  final GlobalKey<FormState> keyFrom = GlobalKey<FormState>();
  final AuthenticationRepository authenticationRepository;
  final UserModel userModel;
  final TextEditingController nameController = TextEditingController();
  final TextEditingController nameReadController = TextEditingController();

  AccountCubit({required this.userModel, required this.authenticationRepository})
      : super(AccountCubitState(
          accountStatus: AccountStatus.initial,
          typeFileAvatar: TypeFileAvatar.initial,
          name: userModel.nickName ?? "",
          readConvention: userModel.readConvention ?? "",
          totalPointModel: TotalPointModel(),
        )) {
    nameController.text = userModel.nickName ?? "";
    nameReadController.text = userModel.readConvention ?? "";
    getTotalPoint();
  }

  getTotalPoint() async {
    var token = await MySharedPreferences.getToken();
    emit(state.copyWith(accountStatus: AccountStatus.loading));
    var user = await authenticationRepository.getUserMoodel(token: token);
    emit(state.copyWith(
        accountStatus: AccountStatus.initial,
        totalPointModel: TotalPointModel(bonusPoint: user?.bonusPoint ?? 0, paymentPoint: user?.point ?? 0)));
  }

  bool checkForm() {
    return keyFrom.currentState?.validate() ?? false;
  }

  void updateAvarFile(avatar) {
    if (avatar.runtimeType == AssetEntity) {
      emit(state.copyWith(
        avatarFile: avatar,
        avatarUrl: null,
        accountStatus: AccountStatus.initial,
        typeFileAvatar: TypeFileAvatar.file,
      ));
    } else if (avatar.runtimeType == String) {
      emit(state.copyWith(avatarFile: null, avatarUrl: avatar, accountStatus: AccountStatus.initial, typeFileAvatar: TypeFileAvatar.url));
    }
  }

  void updateName(String name) {
    emit(state.copyWith(
      name: name,
      accountStatus: AccountStatus.initial,
    ));
  }

  void updateNameRead(String name) {
    emit(state.copyWith(
      readConvention: name,
      accountStatus: AccountStatus.initial,
    ));
  }

  Future<String?> uploadImage({required File file}) async {
    return await authenticationRepository.uploadImage(file: file);
  }

  updateProfile() async {
    emit(state.copyWith(accountStatus: AccountStatus.loading));
    var token = await MySharedPreferences.getToken();
    String urlAvatar = userModel.avatarPath ?? "";
    if (state.typeFileAvatar == TypeFileAvatar.file) {
      var file = await state.avatarFile?.file;
      if (file != null) {
        var imagePath = await uploadImage(file: file);
        if (imagePath != null) {
          urlAvatar = imagePath;
        } else {
          emit(state.copyWith(accountStatus: AccountStatus.error));
          return;
        }
      }
    } else if (state.typeFileAvatar == TypeFileAvatar.url) {
      urlAvatar = state.avatarUrl ?? userModel.avatarPath ?? "";
    }

    var responseUser = await authenticationRepository.updateProfile(
        name: state.name, urlAvatar: urlAvatar, token: token, readConvention: state.readConvention);
    if (responseUser.response != null) {
      emit(state.copyWith(accountStatus: AccountStatus.success));
    } else {
      emit(state.copyWith(accountStatus: AccountStatus.error));
    }
  }

  String? validate(String? text) {
    text = nameController.text;
    if (text.isEmpty) {
      return MyString.notRight;
    }
    return null;
  }

  String? validateReadName(String? text) {
    text = nameReadController.text;
    if (text.isNotEmpty && !text.isKatakana()) {
      return MyString.notKatakana;
    }
    return null;
  }
}
