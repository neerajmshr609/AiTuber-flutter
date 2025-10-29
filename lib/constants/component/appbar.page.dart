import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/avar.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/main.router.constant.dart';
import 'package:ivy_influencer/main/main.cubit.dart';

class AppBarPage extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  const AppBarPage({super.key, required this.title});
  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 40,
      shadowColor: Colors.transparent,
      backgroundColor: Colors.transparent,
      leading: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          ClipOval(
              child: SizedBox(
                  width: 30,
                  height: 30,
                  child: ButtonNotClickMulti(
                      onTap: () {
                        context.push(MainRouterPath.routerAccount);
                      },
                      child: const Avar()))),
        ],
      ),
      leadingWidth: 50,
      title: Text(
        title,
        style: MyTextStyle.body1.copyWith(
            fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white),
      ),
      centerTitle: true,
      actions: [
        InkWell(
          onTap: () {
            context.read<MainCubit>().openEndDrawer();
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
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(40);
}
