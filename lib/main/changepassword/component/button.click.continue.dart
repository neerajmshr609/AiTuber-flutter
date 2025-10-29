import 'package:flutter/material.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/constants/color/color.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';

class ButtonClickForgotPassword extends StatelessWidget {
  final Function() onTap;
  final String title;
  final double width;
  const ButtonClickForgotPassword(
      {super.key, required this.onTap, required this.title, required this.width});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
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
            title,
            style: MyTextStyle.body1.copyWith(
                fontSize: 16, color: Colors.white, fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }
}
