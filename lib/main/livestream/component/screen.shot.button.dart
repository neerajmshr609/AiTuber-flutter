// ignore_for_file: use_build_context_synchronously

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/component/loading/loading.cubit.dart';
import 'package:myscreenshot/myscreenshot_method_channel.dart';
import 'package:native_screenshot_ext/native_screenshot_ext.dart';

import '../../../constants/assets/image.asset.dart';
import '../../../constants/strings/string.asset.dart';
import '../../../constants/textstyle/text.style.asset.dart';

class ScreenShotButton extends StatefulWidget {
  const ScreenShotButton({super.key});

  @override
  State<ScreenShotButton> createState() => _ScreenShotButtonState();
}

class _ScreenShotButtonState extends State<ScreenShotButton> {
  final timeAnimatiton = 500;

  _showOverLay(BuildContext context, String? path) async {
    var pixelRatio =
        WidgetsBinding.instance.platformDispatcher.views.first.devicePixelRatio;

    var physicalScreenSize =
        WidgetsBinding.instance.platformDispatcher.views.first.physicalSize;
 
    var logicalScreenSize =
        physicalScreenSize /
            pixelRatio;
    var logicalWidth = logicalScreenSize.width;
    var logicalHeight = logicalScreenSize.height;
    OverlayState? overlayState = Overlay.of(context);
    double? top = 0;
    double? left = 0;
    double? bottom;
    double width = logicalWidth;
    double height = logicalHeight;
    bool isEnd = false;
    var overlayEntry = OverlayEntry(
      builder: (context) => LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
        return Stack(children: [
          AnimatedPositioned(
              duration: Duration(milliseconds: timeAnimatiton),
              top: top,
              left: left,
              bottom: bottom,
              child: AnimatedContainer(
                  duration: Duration(milliseconds: timeAnimatiton),
                  decoration: BoxDecoration(
                    image: DecorationImage(image: FileImage(File(path ?? ''))),
                    border: isEnd
                        ? Border.all(color: Colors.white, width: 2)
                        : null,
                    borderRadius: isEnd ? BorderRadius.circular(5) : null,
                  ),
                  width: width,
                  height: height,
                  child: isEnd
                      ? Container(
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.3),
                          ),
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.check_circle,
                            color: Colors.green,
                          ),
                        )
                      : const SizedBox.shrink()))
        ]);
      }),
    );
    overlayState.insert(overlayEntry);
    Future.delayed(Duration(milliseconds: timeAnimatiton), () {
      overlayState.setState(() {
        isEnd = true;
      });
    });
    Future.delayed(const Duration(milliseconds: 10), () {
      overlayState.setState(() {
        top = null;
        bottom = 10;
        left = 10;
        width = logicalWidth / 10;
        height = logicalHeight / 10;
      });
      Future.delayed(const Duration(seconds: 2), () {
        overlayEntry.remove();
        overlayEntry.dispose();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () async {
        context.read<LoadingCubit>().makeLoading();
        var data = Platform.isAndroid
            ? await NativeScreenshot.takeScreenshot()
            : await MethodChannelMyscreenshot.takeScreenshot();
        context.read<LoadingCubit>().makeLoading();
        _showOverLay(context, data);
      },
      child: Container(
        decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.5), shape: BoxShape.circle),
        padding: const EdgeInsets.all(13),
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              MyImageAsset.iconScreenShot,
              width: 22,
              height: 22,
              color: Colors.white,
            ),
            const SizedBox(
              height: 3,
            ),
            Text(MyString.liveStreamScreenShot,
                style: MyTextStyle.liveStreamTextButton
                    .copyWith(fontWeight: FontWeight.bold, color: Colors.white))
          ],
        ),
      ),
    );
  }
}
