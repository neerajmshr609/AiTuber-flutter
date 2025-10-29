import 'dart:developer';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:image_cropper/image_cropper.dart';

import 'package:path/path.dart' as path;
import 'package:wechat_camera_picker/wechat_camera_picker.dart';
import 'package:path_provider/path_provider.dart';
import '../color/color.asset.dart';
import '../strings/string.content.dart';
import '../textstyle/text.style.asset.dart';

class MyCameraPickerViewerState extends CameraPickerViewerState {
  Uint8List? tempFile;
  
  File? file;

  @override
  Widget buildBackButton(BuildContext context) {
    return Semantics(
      sortKey: const OrdinalSortKey(0),
      child: GestureDetector(
        onTap: () {
          if (isSavingEntity) {
            return;
          }
          if (previewFile.existsSync()) {
            previewFile.delete();
          }
          Navigator.of(context).pop();
        },
        child: const Icon(
          Icons.close,
          color: Colors.white,
        ),
      ),
    );
  }

  @override
  void dispose() {
    file?.delete();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    if (hasErrorWhenInitializing) {
      return const Center(
        child: Text(
          'fail',
          style: TextStyle(inherit: false),
        ),
      );
    }
    if (!hasLoaded) {
      return const SizedBox.shrink();
    }
    return Material(
      color: Colors.black,
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          Center(
            child: SizedBox(
                height: height - 100 - 120,
                child: ClipRRect(
                    borderRadius: BorderRadius.circular(22),
                    child: buildPreview(context))),
          ),
          buildForeground(context),
          if (isSavingEntity) buildLoading(context),
        ],
      ),
    );
  }

  @override
  Widget buildPreview(BuildContext context) {
    final Widget builder;
    if (widget.viewType == CameraPickerViewType.image) {
      builder = Image.memory(
        previewFile.readAsBytesSync(),
        fit: BoxFit.contain,
      );
    } else {
      builder = Container();
      // builder = Stack(
      //   children: <Widget>[
      //     CropGridViewer.preview(controller: _controller),
      //     Positioned.fill(
      //       child: AnimatedBuilder(
      //         animation: _controller.video,
      //         builder: (_, __) => AnimatedOpacity(
      //           opacity: _controller.isPlaying ? 0 : 1,
      //           duration: kThemeAnimationDuration,
      //           child: GestureDetector(
      //             onTap: _controller.video.play,
      //             child: Center(
      //               child: Container(
      //                 width: 40,
      //                 height: 40,
      //                 decoration: const BoxDecoration(
      //                   color: Colors.white,
      //                   shape: BoxShape.circle,
      //                 ),
      //                 child: const Icon(
      //                   Icons.play_arrow,
      //                   color: Colors.black,
      //                 ),
      //               ),
      //             ),
      //           ),
      //         ),
      //       ),
      //     ),
      //   ],
      // );
    }

    return MergeSemantics(
      child: Semantics(
        image: true,
        sortKey: const OrdinalSortKey(1),
        child: builder,
      ),
    );
  }

  @override
  Widget buildForeground(BuildContext context) {
    return Column(
      children: <Widget>[
        Container(
          height: 100,
          color: Colors.black,
          alignment: Alignment.bottomCenter,
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 16.0),
                child: Semantics(
                  sortKey: const OrdinalSortKey(0),
                  child: buildBackButton(context),
                ),
              ),
              const Spacer(),
              widget.viewType == CameraPickerViewType.image
                  ? Row(
                      children: [
                        buildCropButton(context),
                        const SizedBox(
                          width: 8,
                        ),
                        // buildDownloadButton(context),
                        // const SizedBox(
                        //   width: 16,
                        // )
                      ],
                    )
                  : Row(
                      children: [
                        // buildTrimVideoButton(context),
                        // const SizedBox(
                        //   width: 8,
                        // ),
                        // buildCropVideoButton(context),
                        // const SizedBox(
                        //   width: 8,
                        // ),
                        // buildDownloadButton(context),
                        // const SizedBox(
                        //   width: 16,
                        // )
                      ],
                    )
            ],
          ),
        ),
        const Spacer(),
        Center(
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: createAssetEntityAndPop,
            child: Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(StringContent.sendButton,
                        style: MyTextStyle.heading5
                            .copyWith(color: MyColor.primayMain)),
                    const SizedBox(
                      width: 10,
                    ),
                   
                  ],
                )),
          ),
        ),
        Container(
          height: 62,
          color: Colors.black,
        ),
      ],
    );
  }

  Widget buildCropButton(BuildContext context) {
    return Semantics(
      sortKey: const OrdinalSortKey(0),
      child: GestureDetector(
        onTap: () async {
          var director = await getApplicationDocumentsDirectory();
          if (file == null) {
            file = File('${director.path}/templete.png');
            var isExis = await file!.exists();
            if (!isExis) {
              file!.create();
            }
            file!.writeAsBytes(await previewFile.readAsBytes());
          }
          CroppedFile? croppedFile = await ImageCropper().cropImage(
            sourcePath: file!.path,
            aspectRatioPresets: [
              CropAspectRatioPreset.square,
              CropAspectRatioPreset.ratio3x2,
              CropAspectRatioPreset.original,
              CropAspectRatioPreset.ratio4x3,
              CropAspectRatioPreset.ratio16x9
            ],
            uiSettings: [
              AndroidUiSettings(
                  toolbarTitle: 'Cropper',
                  toolbarColor: Colors.deepOrange,
                  toolbarWidgetColor: Colors.white,
                  initAspectRatio: CropAspectRatioPreset.original,
                  lockAspectRatio: false),
              IOSUiSettings(
                title: 'Cropper',
              ),
              WebUiSettings(
                context: context,
              ),
            ],
          );
          var bytes = await croppedFile?.readAsBytes();
          if (bytes != null) {
            setState(() {
              previewFile.writeAsBytes(bytes);
            });
          }
        },
        child: Icon(Icons.crop),
      ),
    );
  }





  void saveAndPop() async {
    if (isSavingEntity) {
      return;
    }
    setState(() {
      isSavingEntity = true;
    });
    final CameraPickerViewType viewType = widget.viewType;
    if (widget.pickerConfig.onEntitySaving != null) {
      try {
        await widget.pickerConfig.onEntitySaving!(
          context,
          widget.viewType,
          File(widget.previewXFile.path),
        );
      } catch (e, s) {
        handleErrorWithHandler(e, widget.pickerConfig.onError, s: s);
      }
      isSavingEntity = false;
      if (mounted) {
        setState(() {});
      }
      return;
    }
    AssetEntity? entity;
    try {
      final PermissionState ps = await PhotoManager.requestPermissionExtend();
      if (ps == PermissionState.authorized || ps == PermissionState.limited) {
        switch (viewType) {
          case CameraPickerViewType.image:
            final String filePath = previewFile.path;
            entity = await PhotoManager.editor.saveImageWithPath(
              filePath,
              title: path.basename(previewFile.path),
            );
            break;
          case CameraPickerViewType.video:
            entity = await PhotoManager.editor.saveVideo(
              previewFile,
              title: path.basename(previewFile.path),
            );
            break;
        }
        if (widget.pickerConfig.shouldDeletePreviewFile &&
            previewFile.existsSync()) {
          previewFile.delete();
        }
        return;
      }
      handleErrorWithHandler(
        StateError(
          'Permission is not fully granted to save the captured file.',
        ),
        widget.pickerConfig.onError,
      );
    } catch (e, s) {
      realDebugPrint('Saving entity failed: $e');
      handleErrorWithHandler(e, widget.pickerConfig.onError, s: s);
    } finally {
      isSavingEntity = false;
      if (mounted) {
        Navigator.of(context).pop(entity);
      }
    }
  }
}

void handleErrorWithHandler(
  Object e,
  CameraErrorHandler? handler, {
  StackTrace? s,
}) {
  if (handler != null) {
    handler(e, s);
    return;
  }
  throw e;
}

void realDebugPrint(dynamic message) {
  if (!kReleaseMode) {
    log('$message', name: 'CameraPicker - LOG');
  }
}
