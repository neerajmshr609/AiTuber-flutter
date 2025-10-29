// ignore_for_file: depend_on_referenced_packages

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/convert/time.convert.dart';
import 'package:ivy_influencer/constants/list.load.state.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:models/models.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:photo_manager_image_provider/photo_manager_image_provider.dart';

import '../../../constants/choose.image.from.gallery.dart';
import '../../../constants/color/color.asset.dart';
import '../../../constants/open.camera.on.click.dart';
import '../checkpermission/check.permission.cubit.dart';
import 'choose.image.bloc.dart';
import 'load.category.cubit.dart';

class ChooseImageLocalPage extends StatelessWidget {
  final CacheRegisterModel? cacheRegisterModel;
  const ChooseImageLocalPage({super.key, this.cacheRegisterModel});

  @override
  Widget build(BuildContext context) {
    final openCamera = OpenCameraOnClick(
        cacheRegisterModel: cacheRegisterModel,
        afterPickFromCamera: (AssetEntity? asset) {},
        child: Align(
          alignment: Alignment.topLeft,
          child: Container(
              decoration: const BoxDecoration(color: MyColor.neutralSurface),
              alignment: Alignment.center,
              child: const SizedBox(
                width: 48,
                height: 48,
                child: Icon(Icons.camera_alt),
              )),
        ));
    return MultiBlocListener(
      listeners: [
        BlocListener<CheckPermissionImageCubit, PermissionState>(
            listener: (context, state) {
          if (state.hasAccess) {
            context.read<LoadCategoryCubit>().getCategory();
          }
        }),
        BlocListener<LoadCategoryCubit, List<AssetPathEntity>>(
            listener: (context, state) {
          if (state.isNotEmpty) {
            context.read<ChooseImageBloc>().getImage(state.first);
          }
        })
      ],
      child: Scaffold(
        backgroundColor: Colors.white,
        bottomNavigationBar: Container(
          height: 34,
          color: Colors.white,
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child:
                      BlocBuilder<ChooseImageBloc, ListLoadState<AssetEntity>>(
                    buildWhen: (previous, current) =>
                        current.status == ListLoadStatus.success,
                    builder: (context, state) {
                      var listImage = <AssetEntity>[];
                      if (state.status == ListLoadStatus.success) {
                        listImage = state.list;
                      }
                      return GridView.builder(
                        itemCount: listImage.length + 1,
                        controller:
                            context.read<ChooseImageBloc>().scrollController,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisSpacing: 8,
                                childAspectRatio: 1,
                                mainAxisSpacing: 8,
                                crossAxisCount: 3),
                        itemBuilder: (context, index) {
                          if (index == 0) {
                            return openCamera;
                          }
                          var item = listImage[index - 1];
                          return GestureDetector(
                            onTap: () {
                              context.pop(item);
                            },
                            behavior: HitTestBehavior.translucent,
                            child: ImageChild(
                              key: ValueKey<String>(item.id),
                              entity: item,
                              option: const ThumbnailOption(
                                  size: ThumbnailSize.square(200)),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
                BlocBuilder<CheckPermissionImageCubit, PermissionState>(
                  builder: (context, state) {
                    late Widget child;
                    if (state == PermissionState.authorized) {
                      return const SizedBox.shrink();
                    }

                    if (Platform.isIOS && state == PermissionState.limited) {
                      child = const Text(MyString.addImage);
                    } else {
                      child = const Text(MyString.noPermisonImage);
                    }
                    return ChooseImageFromGallery(child: child);
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ImageChild extends StatelessWidget {
  const ImageChild({
    Key? key,
    required this.entity,
    required this.option,
  }) : super(key: key);

  final AssetEntity entity;
  final ThumbnailOption option;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        AssetEntityImage(
          entity,
          isOriginal: false,
          thumbnailSize: option.size,
          thumbnailFormat: option.format,
          fit: BoxFit.cover,
        ),
        if (entity.type == AssetType.video)
          Positioned.fill(
              child: Container(
                  alignment: Alignment.bottomRight,
                  padding: const EdgeInsets.all(4),
                  decoration:
                      BoxDecoration(color: Colors.black.withOpacity(0.5)),
                  child: Text(entity.duration.displayTime,
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w400,
                          fontSize: 10)))),
        if (context.read<ChooseImageBloc>().currentImage?.id == entity.id)
          Positioned.fill(
              child: Container(
                  alignment: Alignment.topRight,
                  padding: const EdgeInsets.all(4),
                  decoration:
                      BoxDecoration(color: Colors.black.withOpacity(0.5)),
                  child: const Icon(
                    Icons.check_circle,
                    color: Colors.red,
                  ))),
      ],
    );
  }
}
