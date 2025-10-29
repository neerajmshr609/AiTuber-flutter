import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/main.dart';
import 'package:models/models.dart';

import '../constants/assets/image.asset.dart';
import 'main.cubit.state.dart';

class MainCubit extends Cubit<MainCubitState> {
  final PageController pageController = PageController();
  final GlobalKey<ScaffoldState> _key = myKey;
  final GlobalKey<ScaffoldState> _keyByPoint = GlobalKey();
  final GlobalKey<ScaffoldState> _keyAccount = GlobalKey();
  MainCubit()
      : super(const MainCubitState(
          status: MainStatus.initial,
          pageNumber: 0,
        )) {
    emit(state.copyWith(pageNumber: 0));
  }

  void selectBottomBar(
      {required int page,
      ConversationModel? conversationModel,
      int? pageNumberGoToConversation}) async {
    if ((page - state.pageNumber).abs() == 1) {
      pageController.animateToPage(page,
          duration: const Duration(milliseconds: 500), curve: Curves.easeIn);
    } else {
      pageController.jumpToPage(page);
    }
    emit(state.copyWith(
        pageNumber: page,
        conversationModel: conversationModel,
        pageNumberGoToConversation: pageNumberGoToConversation));
  }

  void goBackFormScreenConversation() {
    int pageNumberGoToConversation = state.pageNumberGoToConversation ?? 0;
    pageController.jumpToPage(pageNumberGoToConversation);
    emit(state.copyWith(
        pageNumber: pageNumberGoToConversation,
        conversationModel: null,
        pageNumberGoToConversation: null));
  }

  get key => _key;
  get keyByPoint => _keyByPoint;
  get keyAccount => _keyAccount;

  void scrollToPage(int page) {
    emit(state.copyWith(pageNumber: page));
  }

  void openEndDrawer() {
    _key.currentState?.openEndDrawer();
    _keyByPoint.currentState?.openEndDrawer();
    _keyAccount.currentState?.openEndDrawer();
  }

  void closeEndDrawer() {
    _key.currentState?.closeEndDrawer();
    _keyByPoint.currentState?.closeEndDrawer();
    _keyAccount.currentState?.closeEndDrawer();
  }
}

enum MainPageEnum {
  home,
  rank,
  notification,
  star,
  message,
}

extension MainPageEnumExtension on MainPageEnum {
  Color getColor(bool isActive, BuildContext context) {
    if (isActive) {
      return const Color(0xFFC6CDD2);
    }
    return const Color(0xFFC6CDD2);
  }

  Color getColorBackground(bool isActive, BuildContext context) {
    if (isActive) {
      return BottomNavigationBarTheme.of(context).backgroundColor ??
          Colors.yellow;
    }
    return Colors.transparent;
  }

  String get title => _getTitle();

  String get image => _getImage();

  _getImage() {
    switch (this) {
      case MainPageEnum.home:
        return MyImageAsset.iconHome;
      case MainPageEnum.rank:
        return MyImageAsset.iconRank;
      case MainPageEnum.notification:
        return MyImageAsset.iconNotifi;
      case MainPageEnum.star:
        return MyImageAsset.iconGroup;
      case MainPageEnum.message:
        return MyImageAsset.iconMessage;
    }
  }

  _getTitle() {
    switch (this) {
      case MainPageEnum.home:
        return 'ホーム';
      case MainPageEnum.rank:
        return 'ランキング';
      case MainPageEnum.notification:
        return 'お知らせ';
      case MainPageEnum.star:
        return 'フォロー中';
      case MainPageEnum.message:
        return 'メッセージ';
    }
  }
}
