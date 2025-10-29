import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/avar.with.type.contact.dart';
import 'package:ivy_influencer/constants/gradient/gradient.text.dart';
import 'package:ivy_influencer/constants/gradient/my.gradient.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/main.router.constant.dart';
import 'package:ivy_influencer/main.router.dart';
import 'package:models/models.dart';

import 'room.status.cubit.dart';
import 'room.status.cubit.state.dart';

class NotificationCloseLivstream extends StatelessWidget {
  final RoomModel roomModel;
  const NotificationCloseLivstream({super.key, required this.roomModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF424242).withOpacity(0.5),
      ),
      child: BlocConsumer<RoomStatusCubit, RoomStatusCubitState>(
        listener: (context, state) {
          if (state.timeClose <= 0) {
            context.popUntilPath(MainRouterPath.routerMain);
          }
        },
        builder: (context, state) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                margin: const EdgeInsets.all(10),
                width: 282,
                padding: const EdgeInsets.only(
                    top: 16, bottom: 16, left: 10, right: 10),
                decoration: BoxDecoration(
                    color: const Color(0xff999999),
                    borderRadius: BorderRadius.circular(24),
                    // backgroundPopupIdolLive
                    image: DecorationImage(
                        image: AssetImage(
                          MyImageAsset.backgroundPopupIdolLive,
                        ),
                        fit: BoxFit.cover)),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              FittedBox(
                                child: GradientText(
                                    "${roomModel.idol.idolName}また会いましょう",
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFFa136f0),
                                        Color(0xFFe278b1),
                                      ],
                                      stops: [0.5, 1],
                                      transform: GradientRotation(120),
                                    ),
                                    style: MyTextStyle.liveStreamTextButton
                                        .copyWith(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w700)),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Container(
                      margin: const EdgeInsets.only(top: 15, bottom: 15),
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: AvarNormal(
                        avar: roomModel.avatarPath,
                      ),
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              FittedBox(
                                child: GradientText(
                                    "${state.timeClose} 秒後にホーム画面に戻ります",
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFFa136f0),
                                        Color(0xFFe278b1),
                                      ],
                                      stops: [0.5, 1],
                                      transform: GradientRotation(120),
                                    ),
                                    style: MyTextStyle.liveStreamTextButton
                                        .copyWith(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w700)),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(child: Container()),
                        Expanded(
                          flex: 8,
                          child: Container(
                            margin: const EdgeInsets.only(top: 10),
                            padding: const EdgeInsets.only(left: 5, right: 5),
                            height: 44,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(22),
                                gradient: MyGradient.gradientMain),
                            child: InkWell(
                              onTap: () {
                                context.popUntilPath(MainRouterPath.routerMain);
                              },
                              child: Center(
                                child: FittedBox(
                                  child: Text(
                                    "OK",
                                    style: MyTextStyle.body1.copyWith(
                                        fontSize: 15,
                                        color: const Color(0xFFFFFFFF),
                                        fontWeight: FontWeight.w700),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(child: Container()),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
