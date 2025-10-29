// ignore_for_file: deprecated_member_use

import 'dart:ui' as ui;

import 'package:badges/badges.dart' as badges;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/firemessage.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/main/buypoint/buypointoption/buy.point.option.cubit.dart';
import 'package:ivy_influencer/main/conversation/conversation.page.dart';
import 'package:ivy_influencer/main/conversation/list.conversation.cubit.dart';
import 'package:ivy_influencer/main/conversation/list.conversation.page.dart';
import 'package:ivy_influencer/main/cubit/messunseen/mess.unseen.cubit.dart';
import 'package:ivy_influencer/main/cubit/notifyunseen/notify.unseen.cubit.dart';
import 'package:ivy_influencer/main/followerlist/follower.list.page.dart';
import 'package:ivy_influencer/main/listnotification/list.notification.cubit.dart';
import 'package:ivy_influencer/main/listnotification/list.notification.page.dart';
import 'package:ivy_influencer/main/rank/rank.cubit.dart';
import 'package:ivy_influencer/my.life.cycle.dart';
import 'package:models/models.dart';
import '../constants/button.not.click.multi.dart';
import 'drawer/drawer.page.dart';
import 'home/follower/home.list.follower.cubit.dart';
import 'home/home.cubit.dart';
import 'home/home.page.dart';
import 'home/live/home.list.live.idol.cubit.dart';
import 'main.cubit.dart';
import 'main.cubit.state.dart';
import 'rank/rank.page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  LifecycleEventHandler? eventHandle;

  @override
  void initState() {
    eventHandle = LifecycleEventHandler(isCloseServer: true);
    WidgetsBinding.instance.addObserver(eventHandle!);
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(eventHandle!);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.read<MessUnseenCubit>().getMessageUnSeeen();
    context.read<NotifyUnseenCubit>().getUnSeeenNotification();
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => HomeCubit(),
        ),
        BlocProvider(
          create: (context) => HomeListFollowerCubit(),
        ),
        BlocProvider(
          create: (context) => HomeListLiveCubit(),
        ),
        BlocProvider(
          create: (context) => RankCubit(),
        ),
        BlocProvider(
          create: (context) => BuyPointOptionCubit(),
        ),
        BlocProvider(
          create: (context) => ListConversationCubit(),
        ),
      ],
      child: WillPopScope(
        onWillPop: () async => false,
        child: Scaffold(
          key: context.read<MainCubit>().key,
          endDrawerEnableOpenDragGesture: false,
          endDrawer: const DrawerPage(),
          backgroundColor: Colors.white,
          body: BlocConsumer<MainCubit, MainCubitState>(
            listener: (context, state) {
              context.read<MessUnseenCubit>().getMessageUnSeeen();
              context.read<NotifyUnseenCubit>().getUnSeeenNotification();
              if (state.pageNumber == MainPageTab.home.index) {
                context.read<HomeListFollowerCubit>().getListFollower();
                context.read<HomeListLiveCubit>().getListLiveIdol();
                context.read<HomeCubit>().getData();
              }
              if (state.pageNumber == MainPageTab.listconversation.index) {
                context.read<ListConversationCubit>().getListConverSations();
              }
              if (state.pageNumber == MainPageTab.conversation.index) {
                context.read<ListConversationCubit>().handleReadAllMessage(
                    state.conversationModel ?? ConversationModel());
                context.read<MessUnseenCubit>().getMessageUnSeeen();
              }
            },
            builder: (context, state) {
              return PageView(
                controller: context.read<MainCubit>().pageController,
                onPageChanged: context.read<MainCubit>().scrollToPage,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  const HomePage(),
                  const RankPage(),
                  const ListNotificationPage(),
                  const FollowListPage(),
                  const ListConversationPage(),
                  ConversationPage(
                    conversationModel: state.conversationModel,
                  ),
                ],
              );
            },
          ),
          bottomNavigationBar: Container(
            height: 74,
            decoration: const BoxDecoration(
              color: Colors.white,
              border:
                  Border(top: BorderSide(width: 1, color: Color(0xFFbfbfbf))),
              boxShadow: [
                BoxShadow(
                    color: Color(0x66DADADA),
                    offset: Offset(0, -1),
                    blurRadius: 6,
                    spreadRadius: 0),
              ],
            ),
            child: SizedBox(
              width: double.infinity,
              child: Row(
                children: MainPageEnum.values
                    .map(
                        (bottomIcon) => Expanded(child: BottomIcon(bottomIcon)))
                    .toList(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class BottomIcon extends StatelessWidget {
  final MainPageEnum bottomIcon;
  const BottomIcon(this.bottomIcon, {super.key});

  @override
  Widget build(BuildContext context) {
    var currentPage = context.watch<MainCubit>().state.pageNumber;
    return ButtonNotClickMulti(
      onTap: () {
        if (bottomIcon == MainPageEnum.notification) {
          context
              .read<ListNotificationCubit>()
              .getListNotification(TypeNotifyStatus.all);
        }
        context.read<MainCubit>().selectBottomBar(
            conversationModel: null,
            page: bottomIcon.index,
            pageNumberGoToConversation: null);
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          const SizedBox(
            height: 5,
          ),
          BlocBuilder<MessUnseenCubit, int>(
            builder: (context, stateMessageUnseen) {
              return BlocBuilder<NotifyUnseenCubit, UnSeenNoticationModel>(
                builder: (context, stateNotifyUnseen) {
                  FireMessage.addBadge(stateMessageUnseen +
                      stateNotifyUnseen.countNotification());
                  return Stack(
                    clipBehavior: Clip.none,
                    children: [
                      SizedBox(
                        height: 25,
                        child: (bottomIcon == MainPageEnum.message)
                            ? widgetBadgeIcon(
                                stateMessageUnseen, context, currentPage)
                            : (bottomIcon == MainPageEnum.notification)
                                ? widgetBadgeIcon(
                                    stateNotifyUnseen.countNotification(),
                                    context,
                                    currentPage)
                                : iconMenu(
                                    bottomIcon.index == currentPage, context),
                      ),
                    ],
                  );
                },
              );
            },
          ),
          const SizedBox(
            height: 3,
          ),
          Text(bottomIcon.title,
              style: MyTextStyle.caption.copyWith(
                  fontSize: 8,
                  fontWeight: FontWeight.w600,
                  color: bottomIcon.index == currentPage
                      ? const Color(0xFF363636)
                      : const Color(0xFFbbbbbb))),
          const SizedBox(
            height: 4,
          ),
          const SizedBox(
            height: 10,
          )
        ],
      ),
    );
  }

  iconMenu(bool isSelected, BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: isSelected
          ? ShaderMask(
              blendMode: BlendMode.srcIn,
              shaderCallback: (Rect bounds) {
                return ui.Gradient.linear(
                  const Offset(4.0, 24.0),
                  const Offset(24.0, 4.0),
                  [
                    const Color(0xFF363636),
                    const Color(0xFF363636),
                  ],
                );
              },
              child: Image.asset(
                bottomIcon.image,
                color: bottomIcon.getColor(isSelected, context),
              ),
            )
          : ShaderMask(
              blendMode: BlendMode.srcIn,
              shaderCallback: (Rect bounds) {
                return ui.Gradient.linear(
                  const Offset(4.0, 24.0),
                  const Offset(24.0, 4.0),
                  [
                    const Color(0xFFbbbbbb),
                    const Color(0xFFbbbbbb),
                  ],
                );
              },
              child: Image.asset(
                bottomIcon.image,
                color: bottomIcon.getColor(isSelected, context),
                fit: BoxFit.cover,
              ),
            ),
    );
  }

  widgetBadgeIcon(int number, BuildContext context, int currentPage) {
    return badges.Badge(
      showBadge: number > 0,
      position: badges.BadgePosition.topEnd(top: -11, end: 15),
      badgeContent: Center(
          child: Text(number.toString(),
              style: MyTextStyle.body1.copyWith(
                  fontSize: 10,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                  height: 1))),
      child: iconMenu(bottomIcon.index == currentPage, context),
      badgeAnimation: const badges.BadgeAnimation.rotation(
        animationDuration: Duration(seconds: 1),
        colorChangeAnimationDuration: Duration(seconds: 1),
        loopAnimation: false,
        curve: Curves.fastOutSlowIn,
        colorChangeAnimationCurve: Curves.easeInCubic,
      ),
    );
  }
}
