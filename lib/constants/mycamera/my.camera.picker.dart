import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';

import '../button.not.click.multi.dart';
import '../color/color.asset.dart';
import '../helper.dart';
import '../textstyle/text.style.asset.dart';
import 'my.camera.picker.viewer.dart';
import 'my.camera.type.cubit.dart';

class MyCameraPickerState extends CameraPickerState {
  @override
  Widget buildCaptureActions({
    required BuildContext context,
    required BoxConstraints constraints,
    CameraController? controller,
  }) {
    return SizedBox(
      height: 64,
      child: Center(
        child: MergeSemantics(child: buildCaptureButton(context, constraints)),
      ),
    );
  }

  @override
  Future<void> startRecordingVideo() async {
    if (controller.value.isRecordingVideo) {
      return;
    }
    try {
      await controller.startVideoRecording();

      recordStopwatch
        ..reset()
        ..start();
    } catch (e, s) {
      print('Error when start recording video: $e');
      if (!controller.value.isRecordingVideo) {
        handleErrorWithHandler(e, pickerConfig.onError, s: s);
        return;
      }
      try {
        await controller.stopVideoRecording();
      } catch (e, s) {
        print(
          'Error when stop recording video after an error start: $e',
        );
        recordCountdownTimer?.cancel();
        isShootingButtonAnimate = false;
        handleErrorWithHandler(e, pickerConfig.onError, s: s);
      }
      recordStopwatch.stop();
    } finally {
      safeSetState(() {});
    }
  }

  @override
  Future<AssetEntity?> pushToViewer({
    required XFile file,
    required CameraPickerViewType viewType,
  }) async {
    if (viewType == CameraPickerViewType.image) {
      await precacheImage(FileImage(File(file.path)), context);
    }
    return CameraPickerViewer.pushToViewer(
      context,
      pickerConfig: pickerConfig,
      createViewerState: () => MyCameraPickerViewerState(),
      viewType: viewType,
      previewXFile: file,
    );
  }

  @override
  Widget buildCaptureButton(BuildContext context, BoxConstraints constraints) {
    const Size outerSize = Size.square(64);
    return SizedBox.fromSize(
      size: outerSize,
      child: BlocBuilder<MyCameraTypeCubit, CameraType>(
        builder: (context, state) {
          if (state == CameraType.image) {
            return GestureDetector(
                onTap: takePicture, child: Icon(Icons.camera_alt));
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  @override
  Widget buildCameraSwitch(BuildContext context) {
    return ButtonNotClickMulti(
      onTap: switchCameras,
      child: Icon(Icons.rotate_left_rounded),
    );
  }

  @override
  Widget buildSettingActions(BuildContext context) {
    return buildInitializeWrapper(
      builder: (CameraValue v, __) {
        if (v.isRecordingVideo) {
          return const SizedBox.shrink();
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            GestureDetector(
              onTap: () {
                context.pop();
              },
              child: Padding(
                padding: const EdgeInsets.only(left: 24.0),
                child: Icon(Icons.arrow_back_ios_outlined),
              ),
            ),
            const Spacer(),
            if (cameras.length > 1) buildCameraSwitch(context),
            buildFlashModeSwitch(context, v),
            const SizedBox(
              width: 16,
            )
          ],
        );
      },
    );
  }

  @override
  Widget buildForegroundBody(
    BuildContext context,
    BoxConstraints constraints,
    DeviceOrientation? deviceOrientation,
  ) {
    final width = MediaQuery.of(context).size.width;
    return Column(
      children: <Widget>[
        Container(
          height: 100,
          color: Colors.black,
          alignment: Alignment.bottomCenter,
          child: (innerController != null)
              ? Semantics(
                  sortKey: const OrdinalSortKey(0),
                  hidden: innerController == null,
                  child: buildSettingActions(context),
                )
              : Row(
                  children: [
                    IconButton(
                        onPressed: () {
                          context.pop();
                        },
                        icon: const Icon(
                          Icons.arrow_back_ios_outlined,
                          color: Colors.white,
                        ))
                  ],
                ),
        ),
        const Spacer(),
        (innerController != null)
            ? Semantics(
                sortKey: const OrdinalSortKey(2),
                hidden: innerController == null,
                child: buildCaptureActions(
                  context: context,
                  constraints: constraints,
                  controller: innerController,
                ),
              )
            : IconButton(
                onPressed: () async {
                  openAppSettings();
                },
                icon: const Icon(
                  Icons.camera_alt,
                  color: Colors.white,
                )),
        const SizedBox(
          height: 8,
        ),
        SizedBox(
          height: 30,
          width: width,
          child: BlocBuilder<MyCameraTypeCubit, CameraType>(
            builder: (context, state) {
              return Stack(
                children: [
                  AnimatedPositioned(
                      left: state == CameraType.image
                          ? width / 2 -
                              Helper.textSize(
                                          'PHOTO', MyTextStyle.title1)
                                      .width /
                                  2 +
                              2
                          : width / 2 -
                              Helper.textSize('PHOTO', MyTextStyle.title1)
                                  .width -
                              8 -
                              Helper.textSize('VIDEO', MyTextStyle.title1)
                                      .width /
                                  2,
                      duration: const Duration(seconds: 1),
                      child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            GestureDetector(
                              onTap: () {
                                context
                                    .read<MyCameraTypeCubit>()
                                    .changeToImage();
                              },
                              behavior: HitTestBehavior.translucent,
                              child: Text('PHOTO',
                                  style: MyTextStyle.title1.copyWith(
                                      color: state == CameraType.video
                                          ? Colors.white
                                          : MyColor.otherWarning)),
                            ),
                            const SizedBox(
                              width: 16,
                            ),
                            GestureDetector(
                              onTap: () {
                                context
                                    .read<MyCameraTypeCubit>()
                                    .changeToVideo();
                              },
                              behavior: HitTestBehavior.translucent,
                              child: Text('VIDEO',
                                  style: MyTextStyle.title1.copyWith(
                                      color: state == CameraType.image
                                          ? Colors.white
                                          : MyColor.otherWarning)),
                            )
                          ]))
                ],
              );
            },
          ),
        ),
        Container(
          height: 62,
          color: Colors.black,
        ),
      ],
    );
  }
}

extension SafeSetStateExtension on State {
  FutureOr<void> safeSetState(FutureOr<dynamic> Function() fn) async {
    await fn();
    if (mounted &&
        !context.debugDoingBuild &&
        context.owner?.debugBuilding != true) {
      // ignore: invalid_use_of_protected_member
      setState(() {});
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
