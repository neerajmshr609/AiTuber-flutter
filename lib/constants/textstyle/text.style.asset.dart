import 'package:flutter/material.dart';
import '../color/color.asset.dart';

class MyTextStyle {
  static const TextStyle titleIconStyle = TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.w600,
      height: 1.5,
      textBaseline: TextBaseline.ideographic);

  static const TextStyle title1 = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: MyColor.neutralPrimaryText,
    height: 20 / 14,
  );

  static const TextStyle title2 = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: MyColor.neutralPrimaryText,
    height: 16 / 12,
  );

  static const TextStyle heading2 = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w500,
    color: MyColor.neutralPrimaryText,
    height: 48 / 32,
  );

  static const TextStyle heading3 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: MyColor.neutralPrimaryText,
    height: 32 / 24,
  );

  static const TextStyle heading4 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    color: MyColor.neutralPrimaryText,
    height: 28 / 20,
  );

  static const TextStyle heading5 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: MyColor.neutralPrimaryText,
    height: 24 / 16,
  );

  static const TextStyle body1 = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: MyColor.neutralPrimaryText,
    height: 20 / 14,
  );

  static const TextStyle body2 = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: MyColor.neutralPrimaryText,
    height: 16 / 12,
  );

  static const TextStyle body3 = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w400,
    color: MyColor.neutralPrimaryText,
    height: 12 / 10,
  );

  static var caption = const TextStyle(
    fontSize: 8,
    fontWeight: FontWeight.w400,
    color: MyColor.neutralPrimaryText,
    height: 10 / 8,
  );

  static var liveStreamTextButton = const TextStyle(
    fontSize: 6,
    fontWeight: FontWeight.w400,
    color: MyColor.neutralPrimaryText,
    height: 8 / 6,
  );

  static var styleTextBtnLogin = const TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: MyColor.colorBtnLogin,
    height: 8 / 6,
  );
}

extension LinkTextStyle on TextStyle {
  TextStyle get link {
    return copyWith(
        color: Colors.transparent,
        decorationColor: MyColor.primayMain,
        shadows: [
          const Shadow(color: MyColor.primayMain, offset: Offset(0, -3))
        ],
        decoration: TextDecoration.underline,
        decorationThickness: 1);
  }
}
