// ignore_for_file: public_member_api_docs, sort_constructors_first, implementation_imports, depend_on_referenced_packages
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/convert/time.convert.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:models/models.dart';
import 'package:photo_manager/src/types/entity.dart';
import 'package:repository_setting/setting.repository.dart';

import 'component/layout.step.two.dart';
import 'steptwo.cubit.state.dart';

class SteptwoCubit extends Cubit<SteptwoCubitState> {
  final GlobalKey<FormState> keyFrom = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController nameReadController = TextEditingController();
  SettingRepository settingRepository;
  bool isChooseImage = false;
  NameRandomModel nameRandomModel =
      NameRandomModel(listNameOfMale: [], listNameOfFemale: []);
  List<String> listAvatarDefaults = [];
  final CacheRegisterModel? dataCacheRegister;
  SteptwoCubit({required this.settingRepository, this.dataCacheRegister})
      : super(SteptwoCubitState.empty) {
    if (dataCacheRegister != null) {
      setCacheData();
    } else {
      getDataDefault();
    }
  }

  setCacheData() async {
    nameController.text = dataCacheRegister?.name ?? "";
    nameReadController.text = dataCacheRegister?.readName ?? "";
    updateName(dataCacheRegister?.name ?? "");
    updateNameRead(dataCacheRegister?.readName ?? "");
    updateAvarFile(dataCacheRegister?.avatar);
    if (dataCacheRegister?.birthDay != null) {
      updateDate(dataCacheRegister?.birthDay ?? "");
    }
    if (dataCacheRegister?.gender != null) {
      updateGender(dataCacheRegister!.gender!);
    }
    Future.delayed(const Duration(milliseconds: 200)).then(
        (value) => emit(state.copyWith(status: SteptwoStatus.cacheRegister)));
  }

  getDataDefault() async {
    nameRandomModel = await settingRepository.getListNameDefault();
    await setDataDefault();
  }

  setDataDefault() async {
    await setAvatarDefault();
    if (state.name == null && state.nameRead == null) {
      if (state.gender == Gender.male) {
        nameController.text = getRandomString(nameRandomModel.listNameOfMale);
      } else {
        nameController.text = getRandomString(nameRandomModel.listNameOfFemale);
      }
      nameReadController.text = nameController.text;
      updateName(nameController.text);
      updateNameRead(nameReadController.text);
    }
  }

  getAvatarDefault() async {
    listAvatarDefaults =
        await settingRepository.getListImageDefault(state.gender);
  }

  setAvatarDefault() async {
    if (!isChooseImage) {
      await getAvatarDefault();
      emit(state.copyWith(
          typeFileAvatar: TypeFileAvatar.url,
          avatarUrl: getRandomString(listAvatarDefaults)));
    }
  }

  bool checkForm() {
    if (state.date == "") {
      emit(state.copyWith(checkDate: CheckDate.no));
    }
    return keyFrom.currentState?.validate() == true &&
        (state.checkDate == CheckDate.yes);
  }

  void updateName(String name) {
    if (state.name == null) {
      nameReadController.text = "";
    }
    emit(state.copyWith(name: name));
  }

  void updateNameRead(String name) {
    emit(state.copyWith(nameRead: name));
  }

  void updateDate(String date) {
    emit(state.copyWith(date: date, checkDate: CheckDate.yes));
  }

  void updateGender(Gender value) {
    emit(state.copyWith(gender: value));
  }

  void updateAvarFile(avatar) {
    if (avatar.runtimeType == AssetEntity) {
      emit(state.copyWith(
        avatarFile: avatar,
        avatarUrl: null,
        typeFileAvatar: TypeFileAvatar.file,
      ));
    } else if (avatar.runtimeType == String) {
      emit(state.copyWith(
          avatarFile: null,
          avatarUrl: avatar,
          typeFileAvatar: TypeFileAvatar.url));
    }
    isChooseImage = true;
  }

  String? validateName(String? text) {
    if (nameController.text.isEmpty) {
      return MyString.notNul;
    }
    return null;
  }

  String? validateNameRead(String? text) {
    if (text != null &&
        text.isNotEmpty &&
        !nameReadController.text.isKatakana()) {
      return MyString.notKatakana;
    }
    return null;
  }
}

String getRandomString(List<String> stringList) {
  if (stringList.isEmpty) {
    return "";
  }
  Random random = Random();
  int randomIndex = random.nextInt(stringList.length);
  return stringList[randomIndex];
}
