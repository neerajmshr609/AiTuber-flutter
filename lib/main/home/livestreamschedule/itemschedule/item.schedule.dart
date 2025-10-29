// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/animationboder/glowy_borders.dart.dart';
import 'package:ivy_influencer/constants/avar.with.type.contact.dart';
import 'package:ivy_influencer/constants/gradient/gradient.text.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/main/component/idol.can.watch.dart';
import 'package:ivy_influencer/constants/my.animation.bar.dart';
import 'package:models/models.dart';

import 'item.schedule.cubit.dart';
import 'item.schedule.cubit.state.dart';

class ItemSchedule extends StatelessWidget {
  const ItemSchedule({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ItemScheduleCubit, ItemScheduleCubitState>(
      builder: (context, state) {
        var item = state.livestreamScheduleModel;
        return (item.status == LivestreamScheduleStatus.livestreaming)
            ? SizedBox(
                height: 140,
                child: MyAnimatedBar(
                  width: 40,
                  duration: const Duration(milliseconds: 1500),
                  child: IdolCanWatchComponent(
                    idol: state.roomModel,
                    child: itemLiveSchedule(item),
                  ),
                ),
              )
            : itemLiveSchedule(item);
      },
    );
  }

  Widget itemLiveSchedule(LivestreamScheduleModel item) {
    return Container(
      height: 140,
      padding: const EdgeInsets.only(left: 10, right: 10),
      decoration: BoxDecoration(
          color: (item.status == LivestreamScheduleStatus.livestreamed)
              ? Color(0xFFBBBBBB)
              : (item.status == LivestreamScheduleStatus.livestreaming)
                  ? Color(0xFFF7E8FA)
                  : Color(0xFFFFFFFF),
          border: const Border(
              bottom: BorderSide(width: 1, color: Color(0xFF424242)))),
      child: Row(
        children: [
          Expanded(
              child: Container(
            padding: EdgeInsets.only(top: 5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 56,
                  height: 25,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(13),
                    gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          Color(0xFFA139EF),
                          Color(0xFFDB73B9),
                        ]),
                  ),
                  child: Center(
                    child: Container(
                      width: 54,
                      height: 23,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: (item.status ==
                                LivestreamScheduleStatus.livestreamed)
                            ? Color(0xFFBBBBBB)
                            : (item.status ==
                                    LivestreamScheduleStatus.livestreaming)
                                ? Color(0xFFF7E8FA)
                                : Color(0xFFFFFFFF),
                      ),
                      padding: EdgeInsets.only(bottom: 2),
                      child: Center(
                        child: GradientText(item.startTime ?? "",
                            gradient: const LinearGradient(colors: [
                              Color(0xFFA139EF),
                              Color(0xFFDB73B9),
                            ], stops: [
                              0.5,
                              1
                            ], transform: GradientRotation(120)),
                            style: MyTextStyle.liveStreamTextButton.copyWith(
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                                height: 1)),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  item.title ?? "",
                  style: MyTextStyle.body1.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF333333)),
                ),
                Text(
                  "by${item.idolName}",
                  style: MyTextStyle.body1.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF333333)),
                ),
                Text(
                  item.content ?? "",
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: MyTextStyle.body1.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF878787)),
                ),
              ],
            ),
          )),
          (item.status == LivestreamScheduleStatus.livestreaming)
              ? SizedBox(
                  width: 120,
                  height: 120,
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
                      width: 120,
                      height: 120,
                      child: AvarNormal(
                        avar: item.thumbnail ?? '',
                        isCircle: false,
                      ),
                    ),
                  ),
                )
              : SizedBox(
                  width: 120,
                  height: 120,
                  child: AvarNormal(
                    avar: item.thumbnail ?? '',
                    isCircle: false,
                  ),
                )
        ],
      ),
    );
  }
}
