// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/constants/gradient/my.gradient.dart';
import 'package:ivy_influencer/constants/my.dialog.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:models/models.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';

import 'mycamera/my.camera.picker.dart';
import 'mycamera/my.camera.type.cubit.dart';

class OpenCameraOnClick extends StatelessWidget {
  final Widget child;
  final Function(AssetEntity? asset) afterPickFromCamera;
  final CacheRegisterModel? cacheRegisterModel;
  const OpenCameraOnClick(
      {super.key,
      required this.child,
      required this.afterPickFromCamera,
      this.cacheRegisterModel});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        var permissionCamera = await Permission.camera.request();
        var permissionMicrophone = await Permission.microphone.request();
        if (permissionCamera == PermissionStatus.granted &&
            permissionMicrophone == PermissionStatus.granted) {
          context.read<MyCameraTypeCubit>().changeToImage();
          var asset = await CameraPicker.pickFromCamera(
            context,
            createPickerState: () => MyCameraPickerState(),
            pickerConfig: const CameraPickerConfig(enableRecording: true),
          );
          afterPickFromCamera(asset);
        } else {
          var response = await showDialog(
              context: context,
              builder: (BuildContext context) {
                return const DialogRequestPermissionCamera();
              });
          if (response != null && response is bool && response == true) {
            if (cacheRegisterModel != null) {
              await MySharedPreferences.saveCacheRegister(
                  cacheRegisterModel!.copyWith(reOpen: true));
            }
            openAppSettings();
          }
        }
      },
      behavior: HitTestBehavior.translucent,
      child: child,
    );
  }
}

class DialogRequestPermissionCamera extends StatelessWidget {
  const DialogRequestPermissionCamera({super.key});

  @override
  Widget build(BuildContext context) {
    return MyDialog(
      onClickOutSide: () {},
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            MyString.contentRequestPermissionsCamera,
            style: MyTextStyle.body1.copyWith(
              color: Colors.black,
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: ButtonNotClickMulti(
                    onTap: () {
                      context.pop();
                    },
                    child: Container(
                      width: 120,
                      height: 50,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: const Color(0xFFd9d9d9),
                          borderRadius: BorderRadius.circular(10)),
                      child: const Text(MyString.cancel,
                          style: TextStyle(color: Colors.black)),
                    )),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: ButtonNotClickMulti(
                    onTap: () {
                      context.pop(true);
                    },
                    child: Container(
                      width: 120,
                      height: 50,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          gradient: MyGradient.gradientMain,
                          borderRadius: BorderRadius.circular(10)),
                      child: const Text(MyString.openAppSetting,
                          style: TextStyle(color: Colors.white)),
                    )),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
