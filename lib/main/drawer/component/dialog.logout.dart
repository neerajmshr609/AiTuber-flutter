// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/avar.dart';
import 'package:ivy_influencer/constants/color/color.asset.dart';
import 'package:ivy_influencer/constants/firemessage.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/main.router.dart';
import 'package:ivy_influencer/main/cubit/messunseen/mess.unseen.cubit.dart';
import 'package:ivy_influencer/main/cubit/notifyunseen/notify.unseen.cubit.dart';
import 'package:ivy_influencer/main/main.cubit.dart';
import 'package:repository_authentication/authentication.repository.dart';

class DialogLogoutWidget extends StatelessWidget {
  const DialogLogoutWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: <Color>[Color(0xff9190ed), Color(0xfff8c3d3)]),
          ),
          child: Center(
              child: Text(
            MyString.settingsLogout,
            style: MyTextStyle.heading5.copyWith(
                fontSize: 16,
                color: MyColor.neutralBackground,
                fontWeight: FontWeight.w700),
          )),
        ),
        const SizedBox(height: 10),
        Text(
          MyString.settingsLogoutConfir,
          style: MyTextStyle.heading5
              .copyWith(fontSize: 16, color: const Color(0xff666666)),
        ),
        const SizedBox(height: 10),
        const ClipOval(child: SizedBox(width: 100, height: 100, child: Avar())),
        Container(
          margin: const EdgeInsets.only(top: 15),
          padding: const EdgeInsets.all(10),
          width: MediaQuery.of(context).size.width * 0.65,
          decoration: BoxDecoration(
              // color: MyColor.colorStart,
              gradient: const LinearGradient(
                colors: [
                  Color(0xffa139ef),
                  Color(0xffdb73b9)
                ], // Mảng màu để tạo dốc
              ),
              borderRadius: BorderRadius.circular(20)),
          child: InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Center(
              child: Text(
                MyString.btnCancelLogoutTitle,
                style: MyTextStyle.heading5.copyWith(
                    fontSize: 16,
                    color: MyColor.neutralBackground,
                    fontWeight: FontWeight.w500),
              ),
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.only(top: 5, bottom: 15),
          padding: const EdgeInsets.all(10),
          width: MediaQuery.of(context).size.width * 0.65,
          decoration: BoxDecoration(
              color: MyColor.neutralBackground,
              border: Border.all(
                width: 1,
                color: const Color(0xffa139ef),
              ),
              borderRadius: BorderRadius.circular(20)),
          child: InkWell(
            onTap: () async {
              context.read<MainCubit>().selectBottomBar(
                  conversationModel: null,
                  page: 0,
                  pageNumberGoToConversation: null);
              FireMessage.unsubscribeFromTopic();
              await context.read<AuthenticationRepository>().logOut();
              await context.read<NotifyUnseenCubit>().resetNumberUnseen();
              await context.read<MessUnseenCubit>().resetNumberUnseen();
              await MySharedPreferences.clearToken();
              context.popUntilPath('/');
            },
            child: Center(
              child: Text(
                MyString.btnAgreeLogoutTitle,
                style: MyTextStyle.heading5.copyWith(
                    fontSize: 16,
                    color: const Color(0xff333333),
                    fontWeight: FontWeight.w500),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
