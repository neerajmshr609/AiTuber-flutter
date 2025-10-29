// ignore_for_file: depend_on_referenced_packages

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/main.dart';

import 'check.version.cubit.state.dart';

class CheckVersionCubit extends Cubit<CheckVersionCubitState> {
  CheckVersionCubit()
      : super(const CheckVersionCubitState(latestVersion: true)) {
    checkForTheLatestVersion();
  }
  checkForTheLatestVersion() async {
    var onlineVersion = await newVersion.getVersionStatus();
    if (onlineVersion != null &&
        onlineVersion.storeVersion != onlineVersion.localVersion) {
      emit(state.copyWith(latestVersion: false, versionStatus: onlineVersion));
    }
  }
}
