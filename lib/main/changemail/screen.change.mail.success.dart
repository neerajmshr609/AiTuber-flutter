// ignore_for_file: use_build_context_synchronously, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/bottonback.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/main.router.constant.dart';
import 'package:ivy_influencer/main.router.dart';
import 'package:repository_authentication/authentication.repository.dart';

class ScreenChangeMailSuccess extends StatelessWidget {
  const ScreenChangeMailSuccess({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          toolbarHeight: 40,
          shadowColor: Colors.transparent,
          backgroundColor: const Color.fromARGB(255, 0, 0, 0),
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: <Color>[Color(0xff9190ed), Color(0xfff8c3d3)]),
            ),
          ),
          leading: BuottonBackComponent(
            onTap: () async {
              var token = await MySharedPreferences.getToken();
              await context
                  .read<AuthenticationRepository>()
                  .getUserMoodel(token: token);
              context.popUntilPath(MainRouterPath.routerManagerMail);
            },
          ),
          centerTitle: true,
          title: const Text(
            MyString.titlePageChangeMailSuccess,
            style: TextStyle(
                color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14),
          ),
          actions: const [
            SizedBox(
              width: 44,
            )
          ],
        ),
        body: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 30),
              SizedBox(
                  width: 144,
                  height: 140,
                  child: Image.asset(
                    MyImageAsset.avatarBack,
                    fit: BoxFit.contain,
                  )),
              const SizedBox(height: 50),
              SizedBox(
                  width: 75,
                  height: 50,
                  child: Image.asset(
                    MyImageAsset.iconVector,
                    fit: BoxFit.contain,
                  )),
              Container(
                  margin: const EdgeInsets.only(
                      top: 35, right: 15, left: 15, bottom: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        MyString.contentPageChangeMailSuccess,
                        style: MyTextStyle.body1.copyWith(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xff333333)),
                      ),
                    ],
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
