// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/constants/color/color.asset.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/main.router.constant.dart';
import 'package:ivy_influencer/main.router.dart';
import 'package:ivy_influencer/register/tutorial/tutorial.cubit.dart';

class ButtonClickRegister extends StatelessWidget {
  const ButtonClickRegister({super.key});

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
        onTap: () async {
          await context.read<TutorialCubit>().goBackRegister();
          context.popUntilPath(MainRouterPath.routerWelcome);
          context.push(MainRouterPath.routerRegister);
        },
        child: Center(
          child: Text(
            MyString.tutorialBackRegister,
            style: MyTextStyle.body1.copyWith(
                fontSize: 16, color: Colors.white, fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }
}
