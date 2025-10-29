import 'package:flutter/material.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/boxshadown/box.shadown.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:models/models.dart';

class ButtonLoginComponent extends StatelessWidget {
  final ButtonLoginType type;
  final Function() onTap;

  const ButtonLoginComponent(
      {super.key, required this.type, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ButtonNotClickMulti(
        onTap: onTap,
        child: Container(
          height: 40,
          decoration: BoxDecoration(
              color: (type != ButtonLoginType.line)
                  ? Colors.white
                  : const Color(0xff02c755),
              borderRadius: BorderRadius.circular(10),
              boxShadow: [MyBoxShadow.shadowButton]),
          // padding: const EdgeInsets.symmetric(vertical: 15),
          alignment: Alignment.center,
          child: Row(
            children: [
              (type == ButtonLoginType.line)
                  ? Container(
                      margin: const EdgeInsets.only(left: 5),
                      child: SizedBox(
                        width: 40,
                        height: 40,
                        child: Image.asset(
                          type.iconAsset,
                          fit: BoxFit.cover,
                        ),
                      ),
                    )
                  : (type == ButtonLoginType.facebook)
                      ? Container(
                          margin: const EdgeInsets.only(left: 14, right: 4),
                          width: 22,
                          height: 22,
                          child: Image.asset(
                            type.iconAsset,
                            fit: BoxFit.cover,
                          ),
                        )
                      : Container(
                          margin: const EdgeInsets.only(left: 15, right: 5),
                          width: 20,
                          height: 20,
                          child: Image.asset(
                            type.iconAsset,
                            fit: BoxFit.cover,
                          ),
                        ),
              SizedBox(width: (type == ButtonLoginType.line) ? 15 : 20),
              Text(
                type.text,
                style: MyTextStyle.title1.copyWith(
                    fontFamily: "Roboto",
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: (type != ButtonLoginType.line)
                        ? Colors.black
                        : Colors.white),
              ),
            ],
          ),
        ));
  }
}

enum ButtonLoginType {
  line,
  x,
  google,
  apple,
  facebook;
}

extension ButtonLoginExtension on ButtonLoginType {
  String get text => _text();

  String _text() {
    switch (this) {
      case ButtonLoginType.line:
        return 'LINEでログイン';
      case ButtonLoginType.x:
        return 'Xでログイン';
      case ButtonLoginType.google:
        return 'Googleでログイン';
      case ButtonLoginType.facebook:
        return 'Facebookでログイン';
      case ButtonLoginType.apple:
        return 'Appleでログイン';
    }
  }

  SnsLogin convertSnsLogin() {
    switch (this) {
      case ButtonLoginType.line:
        return SnsLogin.line;
      case ButtonLoginType.x:
        return SnsLogin.twitter;
      case ButtonLoginType.google:
        return SnsLogin.gmail;
      case ButtonLoginType.facebook:
        return SnsLogin.facebook;
       case ButtonLoginType.apple:
        return SnsLogin.apple;
    }
  }

  String get iconAsset => _iconAsset();

  String _iconAsset() {
    switch (this) {
      case ButtonLoginType.line:
        return MyImageAsset.iconLine;
      case ButtonLoginType.x:
        return MyImageAsset.iconXx4;
      case ButtonLoginType.google:
        return MyImageAsset.iconGoogle;

      case ButtonLoginType.facebook:
        return MyImageAsset.iconFacebook;
      case ButtonLoginType.apple:
        return MyImageAsset.iconApple;
    }
  }
}
