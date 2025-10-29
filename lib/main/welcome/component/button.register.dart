import 'package:flutter/material.dart';
import 'package:ivy_influencer/constants/boxshadown/box.shadown.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/constants/gradient/my.gradient.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';

import '../../../constants/textstyle/text.style.asset.dart';

class ButtonRegisterComponent extends StatelessWidget {
  final Function() onTap;

  const ButtonRegisterComponent({super.key, required this.onTap});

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
                  gradient: MyGradient.gradientMain,
                  boxShadow: [MyBoxShadow.shadowButton]),
              // padding: const EdgeInsets.symmetric(vertical: 15),
              alignment: Alignment.center,
              child: Text(MyString.registerAccount,
                  style: MyTextStyle.title1.copyWith(
                      fontFamily: "Roboto",
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500)),
            ),
          ],
        ));
  }
}
