// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/animationboder/glowy_borders.dart.dart';
import 'package:ivy_influencer/constants/avar.with.type.contact.dart';
import 'package:ivy_influencer/constants/list.load.state.dart';
import 'package:ivy_influencer/constants/my.animation.bar.dart';
import 'package:models/models.dart';

import '../../component/idol.can.watch.dart';
import '../cubitcomponent/item.room.cubit.dart';
import 'home.list.live.idol.cubit.dart';

class ListLiveIdolComponent extends StatelessWidget {
  const ListLiveIdolComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeListLiveCubit, ListLoadState<RoomModel>>(
      builder: (context, state) {
        var idols = state.list;
        return SizedBox(
          height: 120,
          child: ListView.separated(
            controller: context.read<HomeListLiveCubit>().scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            scrollDirection: Axis.horizontal,
            itemCount: idols.length,
            itemBuilder: (context, index) {
              var idol = idols[index];
              return BlocProvider(
                  create: (BuildContext context) => ItemRoomCubit(
                      roomModel: idol,
                      homeRepository:
                          context.read<HomeListLiveCubit>().homeRepository),
                  child: ChildIdol(idol: idol));
            },
            separatorBuilder: (context, index) {
              return const SizedBox.shrink();
            },
          ),
        );
      },
      listenWhen: (previous, current) {
        return previous.status != ListLoadStatus.loadmore &&
            current.status != ListLoadStatus.loadmore;
      },
      listener: (BuildContext context, ListLoadState<RoomModel> state) {
        // if (state.status == ListLoadStatus.loading) {
        //   context.read<LoadingCubit>().makeLoading();
        // }
        // if (state.status == ListLoadStatus.success) {
        //   context.read<LoadingCubit>().makeNoneLoading();
        // }
      },
    );
  }
}

class ChildIdol extends StatelessWidget {
  final RoomModel idol;
  const ChildIdol({super.key, required this.idol});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ItemRoomCubit, bool>(
      builder: (context, state) {
        return state
            ? Container(
                width: 120,
                height: 120,
                margin: const EdgeInsets.only(right: 5),
                child: AnimatedGradientBorder(
                    borderSize: 3,
                    glowSize: 10,
                    gradientColors: [
                      Color(0xFFA139EF),
                      Color(0xFFDB73B9),
                      Colors.orange,
                      Colors.green
                    ],
                    borderRadius: BorderRadius.circular(12),
                    child: SizedBox(
                      height: 120,
                      width: 120,
                      child: MyAnimatedBar(
                        duration: const Duration(milliseconds: 1500),
                        width: 40,
                        child: IdolCanWatchComponent(
                          idol: idol,
                          child: AvarNormal(
                            avar: idol.thumbnail ?? '',
                            isCircle: false,
                          ),
                        ),
                      ),
                    )),
              )
            : const SizedBox.shrink();
      },
    );
  }
}
