import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/main/chooseimage/loadcategory/load.category.cubit.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';

import '../main/chooseimage/checkpermission/check.permission.cubit.dart';
import 'button.not.click.multi.dart';
import 'dialog/bottom.sheet.dialog.temp.dart';
import 'gradient/my.gradient.dart';
import 'textstyle/text.style.asset.dart';

class ChooseImageFromGallery extends StatelessWidget {
  final Widget child;

  const ChooseImageFromGallery({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    var permissionCubit = context.read<CheckPermissionImageCubit>();
    return GestureDetector(
        onTap: () async {
          if (permissionCubit.state == PermissionState.limited) {
            showChangePermissionOrAddMoreImage(context, permissionCubit);
          } else if (permissionCubit.state == PermissionState.denied) {
            openAppSettings();
          } else {
            permissionCubit.checkPermission();
          }
        },
        behavior: HitTestBehavior.translucent,
        child: child);
  }
}

void showChangePermissionOrAddMoreImage(
    BuildContext context1, CheckPermissionImageCubit permissionCubit) async {
  showModalBottomSheet(
      context: context1,
      constraints: const BoxConstraints(minHeight: 0, minWidth: 0),
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (BuildContext context) => DialogBottomSheetTemp(
            child: Container(
                decoration: const BoxDecoration(
                    color: Colors.transparent,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(16))),
                child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                          width: double.infinity,
                          margin: const EdgeInsets.symmetric(horizontal: 16),
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16)),
                          child: Column(
                            children: [
                              Container(
                                  width: double.infinity,
                                  alignment: Alignment.center,
                                  padding: const EdgeInsets.all(16),
                                  decoration: const BoxDecoration(
                                      borderRadius: BorderRadius.vertical(
                                          top: Radius.circular(16))),
                                  child: const Text(
                                      // 'Bạn đã hạn chế quyền truy cập ảnh , hãy đến màn hình cài đặt và cài đặt quyền cho ứng dụng ',
                                      '写真へのアクセス権限が制限されています。設定画面に移動してアプリの権限を設定してください。',
                                      textAlign: TextAlign.center,
                                      style: MyTextStyle.body1)),
                              const SizedBox(
                                height: 1,
                              ),
                              ButtonNotClickMulti(
                                onTap: () async {
                                  await permissionCubit
                                      .checkPermissionLimited();
                                  context1
                                      .read<LoadCategoryCubit>()
                                      .getCategory();
                                },
                                child: Container(
                                    width: double.infinity,
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                        gradient: MyGradient.gradientMain),
                                    child: const Text('写真を追加する')),
                              ),
                              const SizedBox(
                                height: 1,
                              ),
                              ButtonNotClickMulti(
                                onTap: () => openAppSettings(),
                                child: Container(
                                    width: double.infinity,
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                        borderRadius:
                                            const BorderRadius.vertical(
                                                bottom: Radius.circular(16)),
                                        gradient: MyGradient.gradientMain),
                                    child: const Text('設定')),
                              ),
                              const SizedBox(),
                            ],
                          )),
                      const SizedBox(
                        height: 10,
                      ),
                      ButtonNotClickMulti(
                        onTap: () => Navigator.of(context).pop(),
                        child: Container(
                            alignment: Alignment.center,
                            margin: const EdgeInsets.symmetric(horizontal: 16),
                            padding: const EdgeInsets.all(16),
                            width: double.infinity,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16)),
                            child:
                                const Text('キャンセル', style: MyTextStyle.body1)),
                      ),
                      const SizedBox(
                        height: 50,
                      ),
                    ])),
          ));
  return;
}
