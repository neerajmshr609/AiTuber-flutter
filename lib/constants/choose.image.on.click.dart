// ignore_for_file: depend_on_referenced_packages

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:models/models.dart';
import 'package:photo_manager/photo_manager.dart';

import '../main.router.constant.dart';

class ChooseImageOnClick extends StatelessWidget {
  final Widget child;
  final Gender gender;
  final Function callBack;
  final AssetEntity? currentImage;
  final CacheRegisterModel? cacheRegisterModel;
  const ChooseImageOnClick(
      {super.key,
      required this.child,
      required this.callBack,
      required this.gender,
      this.currentImage,
      this.cacheRegisterModel});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        var imagePick = await context.push(MainRouterPath.routerChooseImagePage,
            extra: ParamChooseImage(
                gender: gender,
                currentImage: currentImage,
                cacheRegisterModel: cacheRegisterModel));
        if (imagePick != null) {
          callBack(imagePick);
        }
      },
      behavior: HitTestBehavior.translucent,
      child: child,
    );
  }
}

class ParamChooseImage {
  final Gender? gender;
  final AssetEntity? currentImage;
  final CacheRegisterModel? cacheRegisterModel;
  ParamChooseImage({this.gender, this.currentImage, this.cacheRegisterModel});
}
