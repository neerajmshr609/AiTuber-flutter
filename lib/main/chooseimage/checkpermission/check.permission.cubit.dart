import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:photo_manager/photo_manager.dart';

class CheckPermissionImageCubit extends Cubit<PermissionState> {
  CheckPermissionImageCubit() : super(PermissionState.notDetermined) {
    checkPermission();
  }

  checkPermission() async {
    final PermissionState ps = await PhotoManager.requestPermissionExtend();
    emit(ps);
  }

  checkPermissionLimited() async {
    await PhotoManager.presentLimited();
  }
}
