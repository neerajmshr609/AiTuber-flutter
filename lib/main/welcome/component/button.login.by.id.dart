import 'package:flutter/material.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/boxshadown/box.shadown.dart';

import '../../../constants/button.not.click.multi.dart';
import '../../../constants/textstyle/text.style.asset.dart';

class ButtonLoginByIdComponent extends StatelessWidget {
  final Function() onTap;
  const ButtonLoginByIdComponent({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ButtonNotClickMulti(
        onTap: onTap,
        child: Stack(
          children: [
            Container(
              height: 40,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [MyBoxShadow.shadowButton]),
              // padding: const EdgeInsets.symmetric(vertical: 15),
              alignment: Alignment.center,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(left: 15),
                    width: 20,
                    child: Image.asset(
                      MyImageAsset.iconEmail,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                      child: ShaderMask(
                    blendMode: BlendMode.srcIn,
                    shaderCallback: (bounds) => const LinearGradient(colors: [
                      Color(0xFFa136f0),
                      Color(0xFFe278b1),
                    ], stops: [
                      0.5,
                      1
                    ], transform: GradientRotation(120))
                        .createShader(
                      Rect.fromLTWH(0, 0, bounds.width, bounds.height),
                    ),
                    child: Text("メールアドレスでログイン",
                        textAlign: TextAlign.left,
                        style: MyTextStyle.title1.copyWith(
                           fontFamily: "Roboto",
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                            overflow: TextOverflow.ellipsis)),
                  ))
                ],
              ),
            ),
          ],
        ));
  }
}
