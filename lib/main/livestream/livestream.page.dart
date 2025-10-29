// ignore_for_file: use_build_context_synchronously
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/avar.with.type.contact.dart';
import 'package:ivy_influencer/constants/circular.progress.custom.dart';
import 'package:ivy_influencer/constants/component/loading/loading.cubit.dart';
import 'package:ivy_influencer/main/livestream/comment/comment.component.dart';
import 'package:ivy_influencer/main/livestream/follower/follower.component.dart';
import 'package:ivy_influencer/main/livestream/hidecomponent/livestream.hide.component.cubit.dart';
import 'package:ivy_influencer/main/livestream/hidecomponent/livestream.hide.component.cubit.state.dart';
import 'package:ivy_influencer/main/livestream/idol/idol.cubit.dart';
import 'package:ivy_influencer/main/livestream/joiner/joiner.component.dart';
import 'package:models/models.dart';
import 'package:repository_authentication/authentication.repository.dart';

import '../../constants/assets/image.asset.dart';
import 'comment/comment.cubit.dart';
import 'comment/comment.cubit.state.dart';
import 'comment/comment.list.cubit.dart';
import 'component/all.button.dart';
import 'component/text.input.dart';
import 'detecttime/detect.time.cubit.dart';
import 'detecttime/detect.time.cubit.state.dart';
import 'gift_receive/gift.receive.view.dart';
import 'idol/idol.web.view.dart';
import 'livestream.cubit.dart';
import 'livestream.cubit.state.dart';
import 'roomstatus/notification.close.livestream.dart';
import 'roomstatus/room.status.cubit.dart';
import 'roomstatus/room.status.cubit.state.dart';
import 'soundmode/sound.mode.cubit.dart';

class LivestreamPage extends StatelessWidget {
  final RoomModel roomModel;
  const LivestreamPage(this.roomModel, {super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RoomStatusCubit, RoomStatusCubitState>(
      listener: (context, stateRoomStatusCubit) {
        if (stateRoomStatusCubit.roomStatus == RoomStatus.close) {
          context.read<IdolCubit>().offSound();
        } else {
          context.read<IdolCubit>().onSound();
        }
      },
      builder: (context, stateRoomStatusCubit) {
        return BlocListener<SoundModeCubit, SoundModeStatus>(
          listener: (context, stateSoundMode) {
            if (stateSoundMode == SoundModeStatus.silent ||
                stateSoundMode == SoundModeStatus.vibrate ||
                stateRoomStatusCubit.roomStatus == RoomStatus.close) {
              context.read<IdolCubit>().offSound();
            } else {
              context.read<IdolCubit>().onSound();
            }
          },
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () {
              FocusScope.of(context).requestFocus(FocusNode());
            },
            child: BlocBuilder<DetectTimeCubit, DetectTimeCubitState>(
              builder: (context, stateDetectTimeCubit) {
                if (stateDetectTimeCubit.status ==
                    DetectTimeStatus.foreground) {
                  context
                      .read<RoomStatusCubit>()
                      .handleOutRoomWhenOpenAppFromBackground();
                }
                return BlocConsumer<LivestreamCubit, LivestreamCubitState>(
                  listener: (context, stateLivestream) {
                    if (stateLivestream.status == LivestreamStatus.loading) {
                      context.read<LoadingCubit>().makeLoading();
                    }
                    if (stateLivestream.status == LivestreamStatus.success) {
                      context.read<LoadingCubit>().makeNoneLoading();
                    }
                  },
                  builder: (context, stateLiveStream) {
                    if (stateLiveStream.statusLoading ==
                        LivestreamLoadingStatus.loadingDone) {
                      context.read<IdolCubit>().loadingLivestreamDone();
                    }
                    return BlocBuilder<LivestreamHideComponentCubit,
                        LivestreamHideComponentCubitState>(
                      builder: (context, stateHideComponent) {
                        return Scaffold(
                          body: Stack(
                            children: [
                              (stateRoomStatusCubit.roomStatus ==
                                      RoomStatus.open)
                                  ? const IdolWebView()
                                  : Positioned.fill(
                                      child: Container(
                                          decoration: const BoxDecoration(
                                            color: Color(0xFFe9d8de),
                                          ),
                                          child: CachedNetworkImage(
                                            imageUrl:
                                                roomModel.backgroundPath ??
                                                    "",
                                            fit: BoxFit.cover,
                                          ))),
                              const Positioned.fill(child: GiftReceiveView()),
                              Positioned.fill(
                                child: GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: () {
                                    context
                                        .read<LivestreamHideComponentCubit>()
                                        .handleActionTapScreen();
                                  },
                                  child: Container(
                                    decoration: const BoxDecoration(
                                        gradient: LinearGradient(
                                            begin: Alignment.topCenter,
                                            end: Alignment.bottomCenter,
                                            stops: [
                                          0.8,
                                          1.2
                                        ],
                                            colors: [
                                          Colors.transparent,
                                          Colors.black
                                        ])),
                                  ),
                                ),
                              ),
                              (stateHideComponent.status ==
                                      HideComponentStatus.hide)
                                  ? const SizedBox.shrink()
                                  : Positioned.fill(
                                      child: Padding(
                                      padding: const EdgeInsets.only(
                                          top: kToolbarHeight),
                                      child: Column(
                                        children: [
                                          SizedBox(
                                            height: 50,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Row(
                                                  children: [
                                                    const SizedBox(
                                                      width: 10,
                                                    ),
                                                    SizedBox(
                                                        width: 40,
                                                        height: 40,
                                                        child: AvarNormal(
                                                            avar: roomModel
                                                                    .avatarPath ??
                                                                '')),
                                                    const SizedBox(
                                                      width: 5,
                                                    ),
                                                    FollowerComponent(
                                                      idol: stateLiveStream
                                                              .idolModel ??
                                                          IdolModel(),
                                                    )
                                                  ],
                                                ),
                                                const SizedBox(width: 15),
                                                Expanded(
                                                  child: Row(
                                                    children: [
                                                      const Expanded(
                                                          child:
                                                              JoinerComponent()),
                                                      const SizedBox(
                                                        width: 5,
                                                      ),
                                                      GestureDetector(
                                                          onTap: () {
                                                            context.pop();
                                                          },
                                                          behavior:
                                                              HitTestBehavior
                                                                  .translucent,
                                                          child: const Icon(
                                                              Icons.close,
                                                              color: Colors
                                                                  .white)),
                                                      const SizedBox(
                                                        width: 5,
                                                      ),
                                                    ],
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                          // const TotalJoinerComponent()
                                        ],
                                      ),
                                    )),
                              Positioned.fill(child: BlocBuilder<CommentCubit,
                                  CommentCubitState>(
                                builder: (context, state) {
                                  var status = state.status;
                                  var isFocusStatus = context
                                          .read<CommentCubit>()
                                          .commentFoucus
                                          .hasFocus &&
                                      status == CommentStatus.focusComment;
                                  return Column(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                          height: 150,
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.9,
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                                right: 20.0),
                                            child: (stateHideComponent
                                                        .status ==
                                                    HideComponentStatus.hide)
                                                ? const SizedBox.shrink()
                                                : const CommentComponent(),
                                          )),
                                      const SizedBox(
                                        height: 15,
                                      ),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          const SizedBox(
                                            width: 5,
                                          ),
                                          Expanded(
                                            child: (stateHideComponent
                                                        .status ==
                                                    HideComponentStatus.hide)
                                                ? const SizedBox.shrink()
                                                : const TextInputLiveStream(),
                                          ),
                                          const SizedBox(
                                            width: 5,
                                          ),
                                          isFocusStatus
                                              ? GestureDetector(
                                                  onTap: () async {
                                                    var responseSend =
                                                        await context
                                                            .read<
                                                                CommentCubit>()
                                                            .send(context
                                                                .read<
                                                                    AuthenticationRepository>()
                                                                .currentUser);
                                                    if (responseSend !=
                                                        null) {
                                                      context
                                                          .read<
                                                              CommentListCubit>()
                                                          .addCommentOfUser(
                                                              responseSend);
                                                    }
                                                  },
                                                  behavior: HitTestBehavior
                                                      .translucent,
                                                  child: Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      const SizedBox(
                                                        width: 5,
                                                      ),
                                                      Image.asset(
                                                        MyImageAsset
                                                            .sendButton,
                                                        width: 40,
                                                        height: 40,
                                                      ),
                                                      const SizedBox(
                                                        width: 10,
                                                      )
                                                    ],
                                                  ),
                                                )
                                              : const AllButtonLiveStream()
                                        ],
                                      ),
                                      isFocusStatus
                                          ? const SizedBox(
                                              height: 6,
                                            )
                                          : const SizedBox(
                                              height: kToolbarHeight,
                                            )
                                    ],
                                  );
                                },
                              )),
                              Positioned.fill(
                                child: (stateLiveStream.statusLoading !=
                                        LivestreamLoadingStatus.loadingDone)
                                    ? Container(
                                        decoration: const BoxDecoration(
                                          color: Color(0xFFe9d8de),
                                        ),
                                        child: CachedNetworkImage(
                                          imageUrl:
                                              roomModel.backgroundPath ?? "",
                                          fit: BoxFit.cover,
                                        ))
                                    : const SizedBox.shrink(),
                              ),
                              Positioned.fill(
                                child: (stateLiveStream.statusLoading !=
                                        LivestreamLoadingStatus.loadingDone)
                                    ? Container(
                                        decoration: BoxDecoration(
                                          color: const Color(0xFF424242)
                                              .withOpacity(0.5),
                                        ),
                                        child: Column(
                                          children: [
                                            Container(
                                                margin: EdgeInsets.only(
                                                    top:
                                                        MediaQuery.of(context)
                                                                    .size
                                                                    .height /
                                                                2 -
                                                            110),
                                                width: 170,
                                                height: 170,
                                                child: CachedNetworkImage(
                                                  imageUrl:
                                                      roomModel.avatarPath ??
                                                          "",
                                                  fit: BoxFit.cover,
                                                )),
                                            const SizedBox(height: 15),
                                            SizedBox(
                                                height: 46,
                                                child: Image.asset((roomModel
                                                            .idolCode ==
                                                        "Sena_Saotome")
                                                    ? MyImageAsset.nameIdol1
                                                    : MyImageAsset
                                                        .nameIdol2)),
                                            const SizedBox(height: 40),
                                            const CircularProgressIndicatorCustom()
                                          ],
                                        ),
                                      )
                                    : const SizedBox.shrink(),
                              ),
                              Positioned.fill(
                                child: (stateRoomStatusCubit.roomStatus ==
                                        RoomStatus.open)
                                    ? const SizedBox.shrink()
                                    : NotificationCloseLivstream(
                                        roomModel: roomModel,
                                      ),
                              )
                            ],
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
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
          Color.fromARGB(0, 255, 255, 255),
          Color(0xFFf7ebfe),
        ],
        strokeWidth: 7,
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
}
