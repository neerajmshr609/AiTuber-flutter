// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/main/drawer/component/dialog.remove.account.dart';

class ButtonDeleteAccountWdget extends StatelessWidget {
  const ButtonDeleteAccountWdget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: InkWell(
            onTap: () {
              showModalBottomSheet(
                isScrollControlled:true,
                context: context,
                builder: (BuildContext context) {
                  return const DialogRemoveAccountWidget();
                },
              );
            },
            child: Container(
              padding: const EdgeInsets.all(15),
              decoration: const BoxDecoration(color: Color(0xfff7e8fa)),
              child: Center(
                  child: Text(
                MyString.settingsDeleteAccount,
                style: MyTextStyle.heading5.copyWith(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xff333333),
                    ),
              )),
            ),
          ),
        ),
      ],
    );
  }
}
