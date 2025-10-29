// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../main/rank/rank.cubit.dart';
import 'gradient/my.gradient.dart';

class TabBarMenu extends StatelessWidget implements PreferredSizeWidget {
  final TabBar tabBar;
  const TabBarMenu({super.key, required this.tabBar});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
            decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: Colors.grey, width: 2)),
                color: Colors.white),
            child: tabBar),
        SizedBox(
          height: 48,
          child: BlocBuilder<RankCubit, int>(
            builder: (context, state) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: state == 0 ?  Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                          height: 5,
                          decoration:
                              BoxDecoration(gradient: MyGradient.gradientMain),
                          child: tabBar),
                    ): SizedBox.shrink(),
                  ) ,
                   Expanded(
                    child: state == 1 ?  Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                          height: 5,
                          decoration:
                              BoxDecoration(gradient: MyGradient.gradientMain),
                          child: tabBar),
                    ): SizedBox.shrink(),
                  ) ,
                   Expanded(
                    child: state == 2 ?  Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                          height: 5,
                          decoration:
                              BoxDecoration(gradient: MyGradient.gradientMain),
                          child: tabBar),
                    ): SizedBox.shrink(),
                  ) ,
                ],
              );
            },
          ),
        )
      ],
    );
  }

  @override
  Size get preferredSize => const Size(double.infinity, 40);
}
