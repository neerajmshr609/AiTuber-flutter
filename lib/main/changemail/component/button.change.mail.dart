import 'package:flutter/material.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';

class BuottonChangeMail extends StatelessWidget {
  final String title;
  final Function() onTap;
  const BuottonChangeMail(
      {super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 40),
      height: 50,
      width: MediaQuery.of(context).size.width * 0.5,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        gradient: const LinearGradient(
          colors: [Color(0xffa139ef), Color(0xffdb73b9)], // Mảng màu để tạo dốc
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: Center(
          child: Text(
            title,
            style: MyTextStyle.title1.copyWith(
                fontSize: 16, color: Colors.white, fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }
}
