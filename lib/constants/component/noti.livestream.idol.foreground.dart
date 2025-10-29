import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/avar.with.type.contact.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/constants/gradient/gradient.text.dart';
import 'package:ivy_influencer/constants/gradient/my.gradient.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/main.router.constant.dart';
import 'package:ivy_influencer/main.router.dart';
import 'package:ivy_influencer/main/cubit/checkpopup/check.popup.cubit.dart';
import 'package:ivy_influencer/main/cubit/checkpopup/check.popup.cubit.state.dart';
import 'package:models/models.dart';

class DialogNotiLivestreamForeground extends StatelessWidget {
  final RoomModel roomModel;
  final BuildContext currentContext;
  final int currentIdolId;
  const DialogNotiLivestreamForeground(
      {super.key,
      required this.roomModel,
      required this.currentIdolId,
      required this.currentContext});

  @override
  Widget build(BuildContext context) {
    return DialogNotification(
      nameIdol: roomModel.idolName ?? "",
      content: "配信を開始しました！！",
      avatarPath: roomModel.avatarPath ?? '',
      titleButton: "見にいく",
      onTapButton: () {
        currentContext.read<CheckPopupCubit>().reset();
        Navigator.pop(context);
        if (MyNavigatorObserver.listRoute.last ==
            MainRouterPath.routerLiveStream) {
          Navigator.pop(context);
        }
        context.push(MainRouterPath.routerLiveStream, extra: roomModel);
      },
      currentContext: currentContext,
    );
  }
}

class DialogNotification extends StatelessWidget {
  final BuildContext currentContext;
  final String nameIdol;
  final String content;
  final String avatarPath;
  final String titleButton;
  final Function() onTapButton;
  const DialogNotification({
    super.key,
    required this.avatarPath,
    required this.titleButton,
    required this.onTapButton,
    required this.nameIdol,
    required this.content,
    required this.currentContext,
  });

  @override
  Widget build(BuildContext context) {
    context.read<CheckPopupCubit>().openPopup();
    return Scaffold(
      backgroundColor: Colors.black.withOpacity(0),
      body: ButtonNotClickMulti(
        onTap: () {
          Navigator.pop(context);
          currentContext.read<CheckPopupCubit>().reset();
        },
        child: Center(
          child: BlocConsumer<CheckPopupCubit, CheckPopupCubitState>(
            listener: (context, state) {
              if (state.handleOffPopup) {
                Navigator.pop(context);
                currentContext.read<CheckPopupCubit>().reset();
              }
            },
            builder: (context, state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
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
                            Expanded(child: Container()),
                            Expanded(
                              flex: 8,
                              child: Column(
                                children: [
                                  FittedBox(
                                    child: GradientText("$nameIdol$content",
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
                            Expanded(
                                child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Container(
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10)),
                                  child: InkWell(
                                      onTap: () {
                                        Navigator.pop(context);
                                        currentContext
                                            .read<CheckPopupCubit>()
                                            .reset();
                                      },
                                      child: const Icon(
                                        Icons.close,
                                        size: 16,
                                      )),
                                ),
                              ],
                            )),
                          ],
                        ),
                        Container(
                          margin: const EdgeInsets.only(top: 15, bottom: 10),
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(40),
                          ),
                          child: AvarNormal(
                            avar: avatarPath,
                          ),
                        ),
                        Row(
                          children: [
                            Expanded(child: Container()),
                            Expanded(
                              flex: 8,
                              child: Container(
                                margin: const EdgeInsets.only(top: 10),
                                padding:
                                    const EdgeInsets.only(left: 5, right: 5),
                                height: 44,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(22),
                                    gradient: MyGradient.gradientMain),
                                child: InkWell(
                                  onTap: onTapButton,
                                  child: Center(
                                    child: FittedBox(
                                      child: Text(
                                        titleButton,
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
        ),
      ),
    );
  }
}
