import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:ivy_influencer/my.life.cycle.dart';
import 'package:notification_permissions/notification_permissions.dart';
import 'package:repository_authentication/authentication.repository.dart';

import 'setting.cubit.state.dart';

class SettingCubit extends Cubit<SettingCubitState> {
  final AuthenticationRepository authenticationRepository;
  LifecycleEventHandler? observer;

  SettingCubit({required this.authenticationRepository})
      : super(const SettingCubitState(
            permissionNotify: false,
            notifyLivstream: false,
            notifyMessages: false)) {
    getData();
    handleLifecycle();
  }
  handleLifecycle() {
    observer = LifecycleEventHandler(
      resumeCallBack: () async {
        getData();
      },
    );
    WidgetsBinding.instance.addObserver(observer!);
  }

  Future<void> getData() async {
    var currentUser = authenticationRepository.currentUser;
    var permissionStatus = false;
    var status =
        await NotificationPermissions.getNotificationPermissionStatus();
    switch (status) {
      case PermissionStatus.denied:
        permissionStatus = false;
      case PermissionStatus.granted:
        permissionStatus = true;
      case PermissionStatus.unknown:
        permissionStatus = false;
      case PermissionStatus.provisional:
        permissionStatus = true;
      default:
        permissionStatus = false;
    }
    emit(state.copyWith(
        permissionNotify: permissionStatus,
        notifyLivstream: currentUser?.flgIdolLivestream ?? false,
        notifyMessages: currentUser?.flgIdolMessage ?? false));
  }

  void handleNotificationMessage(bool value) async {
    var token = await MySharedPreferences.getToken();
    var response = await authenticationRepository.handleOnOffNotification(
        token: token, livstream: state.notifyLivstream, message: value);
    if (response) emit(state.copyWith(notifyMessages: value));
  }

  void handleNotificationLivestream(bool value) async {
    var token = await MySharedPreferences.getToken();
    var response = await authenticationRepository.handleOnOffNotification(
        token: token, livstream: value, message: state.notifyMessages);
    if (response) emit(state.copyWith(notifyLivstream: value));
  }
}
