import 'package:flutter/material.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/constants/color/color.asset.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';

class ButtonClickContinueTutorial extends StatelessWidget {
  final Function() onTap;
  const ButtonClickContinueTutorial({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      height: 40,
      decoration: BoxDecoration(
        color: MyColor.colorBtnLogin,
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [Color(0xffa139ef), Color(0xffdb73b9)], // Mảng màu để tạo dốc
        ),
      ),
      child: ButtonNotClickMulti(
        onTap: () {
          onTap();
        },
        child: Center(
          child: Text(
            MyString.tutorialConti,
            style: MyTextStyle.body1.copyWith(
                fontSize: 16, color: Colors.white, fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }
}
