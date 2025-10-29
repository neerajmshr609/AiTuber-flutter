// ignore_for_file: unused_element

import 'package:flutter/material.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';

import 'dialog.logout.dart';

class ButtonLogoutWdget extends StatefulWidget {
  const ButtonLogoutWdget({super.key});

  @override
  State<ButtonLogoutWdget> createState() => _ButtonLogoutWdgetState();
}

class _ButtonLogoutWdgetState extends State<ButtonLogoutWdget> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: InkWell(
            onTap: () async {
              showModalBottomSheet(
                context: context,
                builder: (BuildContext context) {
                  return const DialogLogoutWidget(
                  );
                },
              );
            },
            child: Container(
              padding: const EdgeInsets.all(15),
              // height: 100,
              decoration: const BoxDecoration(color: Color(0xffffe9ed),),
              child: Center(
                  child: Text(
                MyString.settingsLogout,
                style: MyTextStyle.heading5.copyWith(fontSize: 12, fontWeight: FontWeight.w700, color: const Color(0xff333333)),
              )),
            ),
          ),
        ),
      ],
    );
  }
}
