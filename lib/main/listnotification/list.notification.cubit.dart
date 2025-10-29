// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/list.load.state.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:models/models.dart';
import 'package:repository_notification/repository_notification.dart';

import 'list.notification.cubit.state.dart';

class ListNotificationCubit extends Cubit<ListNotificationCubitState> {
  final NotificationRepository notificationRepository;
  final ScrollController scrollController = ScrollController();
  ListNotificationCubit({
    required this.notificationRepository,
  }) : super(
          ListNotificationCubitState(
            typeNotifyStatus: TypeNotifyStatus.all,
            unSeenNoticationModel:
                UnSeenNoticationModel(all: 0, user: 0, campaign: 0),
          ),
        ) {
    getListNotification(state.typeNotifyStatus);
    scrollController.addListener(_onScroll);
  }

  getUnseenNotification() async {
    var token = await MySharedPreferences.getToken();
    UnSeenNoticationModel unSeenNoticationModel =
        await notificationRepository.getUnSeenNotification(token: token);
    emit(state.copyWith(unSeenNoticationModelNew: unSeenNoticationModel));
  }

  void getListNotification(TypeNotifyStatus typeNotifyStatus) async {
    var token = await MySharedPreferences.getToken();
    emit(state.copyWith(
      list: [],
      typeNotifyStatusNew: typeNotifyStatus,
      status: ListLoadStatus.loading,
      isFullStatus: IsFullStatus.havemore,
    ));
    getUnseenNotification();
    var listNotification = await notificationRepository.getListNotification(
        token: token, typeNotifyStatus: typeNotifyStatus);
    emit(
        state.copyWith(list: listNotification, status: ListLoadStatus.success));
  }

  Future<void> _onScroll() async {
    var token = await MySharedPreferences.getToken();
    if (state.status == ListLoadStatus.loading) return;
    if ((scrollController.position.extentAfter < 100) &&
        (scrollController.position.extentBefore > 0)) {
      if (state.status != ListLoadStatus.loadmore &&
          state.isFullStatus != IsFullStatus.isfull) {
        emit(state.copyWith(status: ListLoadStatus.loadmore));
        var listAddMore = await notificationRepository.getListNotificationMore(
            token: token, typeNotifyStatus: state.typeNotifyStatus);
        if (listAddMore.isEmpty) {
          emit(state.copyWith(
              status: ListLoadStatus.success,
              isFullStatus: IsFullStatus.isfull));
        } else {
          emit(state.copyWith(
              status: ListLoadStatus.success,
              list: [...state.list, ...listAddMore]));
        }
      }
    }
  }

  Future<void> readNotification(
      NoticationModel noticationModel, int index) async {
    var token = await MySharedPreferences.getToken();
    emit(state.copyWith(status: ListLoadStatus.initial));
    state.list[index] = noticationModel.copyWith(readStatus: ReadStatus.read);
    await notificationRepository.readNotification(
        token: token, idNotification: noticationModel.id ?? 0);
    emit(state.copyWith(list: state.list, status: ListLoadStatus.success));
  }

  Future<void> haveNewNotification(int idNotify) async {
    var token = await MySharedPreferences.getToken();
    var notification = await notificationRepository.getNotificationById(
        token: token, idNotify: idNotify);
    if (notification != null &&
        (state.typeNotifyStatus == TypeNotifyStatus.all ||
            state.typeNotifyStatus == notification.notifyType)) {
      emit(state.copyWith(list: [notification, ...state.list]));
    }
  }
}
