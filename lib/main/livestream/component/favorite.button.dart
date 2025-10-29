import 'dart:async';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/main.router.constant.dart';
import 'package:ivy_influencer/main/cubit/current.router.cubit.dart';
import 'package:ivy_influencer/main/livestream/hidecomponent/livestream.hide.component.cubit.dart';
import 'package:ivy_influencer/main/livestream/hidecomponent/livestream.hide.component.cubit.state.dart';
import 'package:repository_authentication/authentication.repository.dart';
import 'package:vibration/vibration.dart';

import '../../../constants/gradient/gradient.text.dart';
import '../../../constants/strings/string.asset.dart';
import '../livestream.cubit.dart';
import '../livestream.cubit.state.dart';
import '../reaction/reaction.cubit.dart';
import '../reaction/reaction.cubit.state.dart';

class FavoriteButton extends StatefulWidget {
  const FavoriteButton({super.key});

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton>
    with TickerProviderStateMixin {
  List<OverlayEntry> overlayEntris = [];
  GlobalKey globalKey = GlobalKey();
  final timeAnimatiton = 6;
  @override
  void initState() {
    super.initState();
  }

  _showOverLay(BuildContext context) async {
    RenderBox? renderBox =
        globalKey.currentContext?.findRenderObject() as RenderBox?;
    Offset offset = renderBox!.localToGlobal(Offset.zero);
    OverlayState? overlayState = Overlay.of(context);
    var listDistance = List.generate(10, (index) => (index - 5) * 4);
    var distanceToButtonDy = Random().nextInt(listDistance.length);
    var distanceToButton = 0;
    var overlayEntry = OverlayEntry(
      builder: (context) => LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
        return Stack(children: [
          AnimatedPositioned(
            duration: Duration(seconds: timeAnimatiton),
            top: offset.dy + distanceToButton,
            left: offset.dx + listDistance[distanceToButtonDy],
            child: BlocBuilder<CurrentRouteCubit, String>(
              builder: (context, currentRoute) {
                return Visibility(
                  visible: currentRoute == MainRouterPath.routerLiveStream,
                  child: ShaderMask(
                      shaderCallback: (Rect bounds) {
                        return ui.Gradient.linear(
                            bounds.centerLeft,
                            bounds.centerRight,
                            [
                              const Color(0xFFa136f0),
                              const Color(0xFFe278b1),
                            ],
                            [0.5, 1],
                            TileMode.mirror);
                      },
                      child: const Icon(
                        Icons.favorite,
                        size: 35,
                        color: Colors.white,
                      )),
                );
              },
            ),
          )
        ]);
      }),
    );
    overlayState.insert(overlayEntry);
    overlayEntris.add(overlayEntry);
    Future.delayed(const Duration(milliseconds: 100), () {
      distanceToButton = -MediaQuery.of(context).size.height.toInt();
      overlayState.setState(() {});
      Future.delayed(Duration(seconds: timeAnimatiton), () {
        if (overlayEntris.contains(overlayEntry)) {
          overlayEntry.remove();
          overlayEntry.dispose();
          overlayEntris.remove(overlayEntry);
        }
      });
    });
  }

  @override
  Widget build(BuildContext context1) {
    return BlocBuilder<LivestreamCubit, LivestreamCubitState>(
      builder: (context, stateLivestream) {
        return BlocListener<ReactionCubit, ReactionCubitState>(
          listenWhen: (previous, current) =>
              previous.lastReaction != current.lastReaction,
          listener: (context2, state) {
            if (state.lastReaction != null && stateLivestream.statusLoading == LivestreamLoadingStatus.loadingDone) {
              _showOverLay(context);
            }
          },
          child: GestureDetector(
            onTap: () async {
              Vibration.vibrate(duration: 300);
              context.read<ReactionCubit>().addReaction();
            },
            child: BlocBuilder<LivestreamHideComponentCubit,
                LivestreamHideComponentCubitState>(
              builder: (context, stateHideComponent) {
                return (stateHideComponent.status == HideComponentStatus.hide)
                    ? Container(
                        padding: const EdgeInsets.all(12),
                        key: globalKey,
                      )
                    : Container(
                        decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.5),
                            shape: BoxShape.circle),
                        padding: const EdgeInsets.all(12),
                        alignment: Alignment.center,
                        child: BlocBuilder<ReactionCubit, ReactionCubitState>(
                          builder: (context, state) {
                            return Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                (state.lastReaction?.createId ==
                                        context
                                            .read<AuthenticationRepository>()
                                            .currentUser
                                            ?.id)
                                    ? ShaderMask(
                                        shaderCallback: (Rect bounds) {
                                          return ui.Gradient.linear(
                                              bounds.centerLeft,
                                              bounds.centerRight,
                                              [
                                                const Color(0xFFa136f0),
                                                const Color(0xFFe278b1),
                                              ],
                                              [0.5, 1],
                                              TileMode.mirror);
                                        },
                                        child: Icon(
                                          Icons.favorite,
                                          key: globalKey,
                                          size: 25,
                                          color: Colors.white,
                                        ))
                                    : Icon(
                                        Icons.favorite,
                                        key: globalKey,
                                        size: 25,
                                        color: Colors.white,
                                      ),
                                (state.lastReaction?.createId ==
                                        context
                                            .read<AuthenticationRepository>()
                                            .currentUser
                                            ?.id)
                                    ? GradientText(MyString.liveStreamFavorite,
                                        gradient: const LinearGradient(colors: [
                                          Color(0xFFa136f0),
                                          Color(0xFFe278b1),
                                        ], stops: [
                                          0.5,
                                          1
                                        ], transform: GradientRotation(120)),
                                        style: MyTextStyle.liveStreamTextButton
                                            .copyWith(
                                                fontWeight: FontWeight.bold))
                                    : Text(MyString.liveStreamFavorite,
                                        style: MyTextStyle.liveStreamTextButton
                                            .copyWith(
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white)),
                              ],
                            );
                          },
                        ),
                      );
              },
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    for (var overlayEntry in overlayEntris) {
      overlayEntry.remove();
      overlayEntry.dispose();
    }
    overlayEntris.clear();
    super.dispose();
  }
}
