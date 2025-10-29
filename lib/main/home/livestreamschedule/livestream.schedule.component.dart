// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, avoid_unnecessary_containers, use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/circular.progress.custom.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/main/home/home.cubit.dart';
import 'package:ivy_influencer/main/home/home.cubit.state.dart';
import 'package:ivy_influencer/main/home/livestreamschedule/itemschedule/item.schedule.dart';

import '../cubitcomponent/date.schedule.cubit.dart';
import 'itemschedule/item.schedule.cubit.dart';

class LivestreamScheduleComponent extends StatelessWidget {
  const LivestreamScheduleComponent({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeCubitState>(
      builder: (context, state) {
        return Container(
          padding: const EdgeInsets.only(left: 10, right: 10),
          child: Column(
            children: [
              state.dataLivestreamSchedule.isNotEmpty
                  ? Container(
                      height: 25,
                      decoration: const BoxDecoration(
                          gradient: LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [
                            Color(0xFF908EED),
                            Color(0xFFA99DE8),
                            Color(0xFFB2A1E6),
                            Color(0xFFD4B2DE),
                            Color(0xFFEEBDD6),
                            Color(0xFFF4C0D1),
                          ])),
                      child: Center(
                        child: BlocBuilder<DateScheduleCubit, String>(
                          builder: (context, state) {
                            return Text(
                              state,
                              style: MyTextStyle.body1.copyWith(
                                  fontSize: 14,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600),
                            );
                          },
                        ),
                      ),
                    )
                  : Container(),
              Expanded(
                child: ListView.builder(
                  controller: context.read<HomeCubit>().scrollController,
                  physics: ClampingScrollPhysics(),
                  // clipBehavior: Clip.values[0],
                  shrinkWrap: true,
                  scrollDirection: Axis.vertical,
                  itemCount: state.dataLivestreamSchedule.length,
                  itemBuilder: (context, index) {
                    var item = state.dataLivestreamSchedule[index];
                    return BlocProvider(
                        key: Key(item.id ?? "-1"),
                        create: (BuildContext context) =>
                            ItemScheduleCubit(
                                homeRepository: context
                                    .read<HomeCubit>()
                                    .homeRepository,
                                livestreamScheduleModel: item),
                        child: Row(
                          children: [
                            Container(
                              height: 140,
                              width: 25,
                              decoration: BoxDecoration(
                                  border: (index - 1 >= 0 &&
                                              item.timeSlot ==
                                                  state
                                                      .dataLivestreamSchedule[
                                                          index - 1]
                                                      .timeSlot ||
                                          index == 0 &&
                                              state.dataLivestreamSchedule
                                                      .length >
                                                  2 &&
                                              item.timeSlot !=
                                                  state
                                                      .dataLivestreamSchedule[
                                                          index + 1]
                                                      .timeSlot)
                                      ? Border(
                                          bottom: BorderSide(
                                              width: 1,
                                              color: Colors.white))
                                      : null,
                                  gradient: LinearGradient(
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                      colors: [
                                        Color(0xFFA139EF),
                                        Color(0xFFDB73B9),
                                      ])),
                              padding: EdgeInsets.only(top: 5, left: 5),
                              child: Text(
                                (index - 1 >= 0 &&
                                            item.timeSlot !=
                                                state
                                                    .dataLivestreamSchedule[
                                                        index - 1]
                                                    .timeSlot) ||
                                        index == 0
                                    ? item.timeSlot ?? ""
                                    : "",
                                style: MyTextStyle.body1.copyWith(
                                    fontSize: 14,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                            Expanded(
                              child: ItemSchedule(),
                            ),
                          ],
                        ));
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class CircularProgressIndicatorCustom extends StatefulWidget {
  const CircularProgressIndicatorCustom({super.key});

  @override
  State<CircularProgressIndicatorCustom> createState() =>
      _CircularProgressIndicatorCustomState();
}

class _CircularProgressIndicatorCustomState
    extends State<CircularProgressIndicatorCustom>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    _animationController =
        AnimationController(vsync: this, duration: const Duration(seconds: 1));
    _animationController.addListener(() => () {});
    _animationController.repeat();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
        turns: Tween(begin: 0.0, end: 1.0).animate(_animationController),
        child: GradientCircularProgressIndicator(
          radius: 20,
          gradientColors: const [
            Color(0xFFA139EF),
            Color.fromARGB(255, 240, 216, 254),
          ],
          strokeWidth: 5,
        ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
}
