import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:models/models.dart';

class DialogConectSnsWidget extends StatelessWidget {
  const DialogConectSnsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 20),
        ...SnsLogin.values
            .map((element) => Container(
                  margin: const EdgeInsets.only(
                      top: 10, bottom: 5, left: 20, right: 20),
                  padding: (element != SnsLogin.values.last)
                      ? const EdgeInsets.only(bottom: 15)
                      : null,
                  decoration: (element != SnsLogin.values.last)
                      ? const BoxDecoration(
                          border: Border(
                              bottom: BorderSide(
                                  width: 1,
                                  color: Color.fromARGB(255, 220, 220, 220))))
                      : null,
                  child: ButtonNotClickMulti(
                    onTap: () {
                      context.pop(element);
                    },
                    child: Row(
                      children: [
                        (element == SnsLogin.twitter)
                            ? Container(
                                margin: const EdgeInsets.only(left: 5),
                                child: Image.asset(
                                  element.iconAsset,
                                  fit: BoxFit.contain,
                                  width: 30,
                                  height: 30,
                                ),
                              )
                            : SizedBox(
                                width: 35,
                                height: 35,
                                child: Image.asset(
                                  element.iconAsset,
                                  fit: BoxFit.contain,
                                ),
                              ),
                        const SizedBox(width: 20),
                        Text(element.text)
                      ],
                    ),
                  ),
                ))
            .toList(),
        const SizedBox(height: 50)
      ],
    );
  }
}

extension SnsLoginExtension on SnsLogin {
  String get iconAsset => _iconAsset();

  String _iconAsset() {
    switch (this) {
      case SnsLogin.line:
        return MyImageAsset.iconLine;
      case SnsLogin.twitter:
        return MyImageAsset.iconXx4;
      case SnsLogin.gmail:
        return MyImageAsset.iconGoogle;
      case SnsLogin.facebook:
        return MyImageAsset.iconFacebook;
       case SnsLogin.apple:
        return MyImageAsset.iconApple;
    }
  }
}
