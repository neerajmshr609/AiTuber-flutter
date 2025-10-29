import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/avar.dart';
import 'package:ivy_influencer/constants/bottonback.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/main.router.constant.dart';
import 'package:repository_authentication/authentication.repository.dart';

import 'component/button.change.mail.dart';

class ManagerMailPage extends StatelessWidget {
  const ManagerMailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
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
        leading: const BuottonBackComponent(),
        centerTitle: true,
        title: Text(
          MyString.titlePageChangeEmail,
          style: MyTextStyle.body1.copyWith(
              fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white),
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
        decoration: const BoxDecoration(color: Colors.white),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      MyString.titleEmailConnect,
                      style: MyTextStyle.body1.copyWith(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Colors.black),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.only(
                      top: 10, bottom: 10, left: 20, right: 20),
                  decoration: const BoxDecoration(
                      border: Border(
                          bottom: BorderSide(width: 1, color: Colors.grey))),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const ClipOval(
                        child: SizedBox(
                          width: 50,
                          height: 50,
                          child: Avar(),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                          context
                                  .read<AuthenticationRepository>()
                                  .currentUser
                                  ?.email ??
                              "",
                          style: MyTextStyle.body1.copyWith(
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                              color: Colors.black)),
                    ],
                  ),
                )
              ],
            ),
            BuottonChangeMail(
              title: MyString.btnChangeMail,
              onTap: () {
                context.push(MainRouterPath.routerChangeMail);
              },
            ),
          ],
        ),
      ),
    );
  }
}
