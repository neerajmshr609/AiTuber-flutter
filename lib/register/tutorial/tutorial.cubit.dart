// ignore_for_file: public_member_api_docs, sort_constructors_first, implementation_imports
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:repository_authentication/src/authentication.repository.dart';
import 'package:repository_setting/setting.repository.dart';
import 'tutorial.cubit.state.dart';

class TutorialCubit extends Cubit<TutorialCubitState> {
  final PageController pageController = PageController();
  final SettingRepository settingRepository;
  final AuthenticationRepository authenticationRepository;
  TutorialCubit(this.settingRepository, this.authenticationRepository)
      : super(const TutorialCubitState(currentPage: 0, listTutorial: [])) {
    getTutorialImage();
  }

  getTutorialImage() async {
    emit(state.copyWith(
        listTutorial: await SettingRepository().getTutorialImage()));
  }

  void goToNext() {
    if (state.currentPage < state.listTutorial.length - 1) {
      var index = state.currentPage + 1;
      pageController.jumpToPage(index);
      emit(state.copyWith(currentPage: index));
    } else {
      for (var element in state.listTutorial) {
        CachedNetworkImage.evictFromCache(element.content ?? "");
        CachedNetworkImage.evictFromCache(element.head ?? "");
      }
      goHome();
    }
  }

  void goHome() {
    authenticationRepository.updateUserFromTutorial();
  }

  void scrollToPage(int page) {
    emit(state.copyWith(currentPage: page));
  }

  goBackRegister()async {
    authenticationRepository.logOut();
     await MySharedPreferences.clearToken();
  }
}
