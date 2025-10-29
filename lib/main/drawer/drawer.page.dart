import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/main/drawer/component/button.delete.account.dart';
import 'package:ivy_influencer/main/drawer/component/button.logout.dart';
import 'package:ivy_influencer/main/main.cubit.dart';
import 'package:repository_authentication/authentication.repository.dart';

import 'component/button.item.dart';
import 'constant/constant.drawer.dart';

class DrawerPage extends StatelessWidget {
  const DrawerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(0, 255, 255, 255),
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
        leading: InkWell(
            onTap: () {
              context.read<MainCubit>().closeEndDrawer();
            },
            child: const Icon(
              Icons.arrow_back_ios,
              size: 24,
              color: Colors.white,
            )),
        centerTitle: true,
        title: const Text(
          MyString.settingsTitle,
          style: TextStyle(
              color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14),
        ),
        actions: [
          InkWell(
            onTap: () {
              context.read<MainCubit>().closeEndDrawer();
            },
            child: Image.asset(
              MyImageAsset.iconSettings,
              width: 24,
              height: 24,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(
            width: 20,
          )
        ],
      ),
      body: Row(
        children: [
          Expanded(
              flex: 4,
              child: InkWell(
                onTap: () {
                  context.read<MainCubit>().closeEndDrawer();
                },
              )),
          Expanded(
              flex: 6,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: const Color.fromARGB(255, 71, 71, 71)
                          .withOpacity(0.5),
                      spreadRadius: 5,
                      blurRadius: 7,
                      offset: const Offset(0, 0),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Expanded(
                        child: SingleChildScrollView(
                      child: Column(
                        children: [
                          const SizedBox(
                            height: 20,
                          ),
                          if (DrawerType.values.isNotEmpty)
                            Column(
                              children: DrawerType.values.map((element) {
                                return (context
                                                .read<
                                                    AuthenticationRepository>()
                                                .currentUser
                                                ?.isSns ==
                                            true &&
                                        (element == DrawerType.changePass ||
                                            element == DrawerType.emailManager))
                                    ? const SizedBox.shrink()
                                    : ItemButtonDrawer(
                                        drawerType: element,
                                        isEnd:
                                            element == DrawerType.values.last,
                                      );
                              }).toList(),
                            )
                          else
                            const SizedBox.shrink(),
                          // for (var i = 0; i < DrawerType.values.length; i++)

                          const SizedBox(
                            height: 20,
                          ),
                        ],
                      ),
                    )),
                    const ButtonLogoutWdget(),
                    const SizedBox(height: 10),
                    const ButtonDeleteAccountWdget(),
                    const SizedBox(height: 50),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}
