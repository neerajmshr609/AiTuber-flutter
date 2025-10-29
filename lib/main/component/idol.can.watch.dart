// ignore_for_file: use_build_context_synchronously, unused_import

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/main.router.constant.dart';
import 'package:ivy_influencer/main/home/follower/home.list.follower.cubit.dart';
import 'package:ivy_influencer/main/home/home.cubit.dart';
import 'package:ivy_influencer/main/home/live/home.list.live.idol.cubit.dart';
import 'package:models/models.dart';

class IdolCanWatchComponent extends StatelessWidget {
  final Widget child;
  final RoomModel idol;
  const IdolCanWatchComponent(
      {super.key, required this.child, required this.idol});

  @override
  Widget build(BuildContext context) {
    return ButtonNotClickMulti(
        onTap: () async {
          await context.push(MainRouterPath.routerLiveStream, extra: idol);
          context.read<HomeListFollowerCubit>().getListFollower();
          context.read<HomeListLiveCubit>().getListLiveIdol();
           context.read<HomeCubit>().getData();
        },
        child: child);
  }
}
