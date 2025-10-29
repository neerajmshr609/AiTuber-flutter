import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/component/appbar.page.dart';
import 'package:ivy_influencer/constants/gradient/my.gradient.dart';
import 'package:ivy_influencer/constants/list.load.state.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/main/cubit/notifyunseen/notify.unseen.cubit.dart';
import 'package:models/models.dart';

import 'component.show.list.notification.dart';
import 'list.notification.cubit.dart';
import 'list.notification.cubit.state.dart';

class ListNotificationPage extends StatelessWidget {
  const ListNotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage(MyImageAsset.backgroundRegister))),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: const AppBarPage(
          title: MyString.notificationListTitle,
        ),
        body: BlocBuilder<ListNotificationCubit, ListNotificationCubitState>(
          builder: (context, state) {
            return Container(
                color: Colors.white,
                child: DefaultTabController(
                  length: 3,
                  child: Container(
                    color: Colors.white,
                    width: double.infinity,
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.only(left: 5, right: 5),
                            decoration: const BoxDecoration(
                                color: Colors.white,
                                border: Border(
                                    bottom: BorderSide(
                                        width: 1, color: Color(0xffb9aebc)))),
                            child: Stack(
                              alignment: AlignmentDirectional.bottomCenter,
                              children: [
                                TabBar(
                                    onTap: (value) {
                                      context
                                          .read<ListNotificationCubit>()
                                          .getListNotification(
                                              TypeNotifyStatus.values[value]);
                                    },
                                    labelColor: Colors.black,
                                    labelStyle: MyTextStyle.title1.copyWith(
                                        fontSize: 12,
                                        color: const Color(0xFF333333),
                                        fontWeight: FontWeight.w500),
                                    unselectedLabelStyle: MyTextStyle.title1
                                        .copyWith(
                                            fontSize: 12,
                                            color: const Color(0xFF333333),
                                            fontWeight: FontWeight.w500),
                                    labelPadding: EdgeInsets.zero,
                                    indicatorWeight: 0.1,
                                    indicatorColor: const Color(0xff9190ed).withOpacity(0),
                                    tabs: TypeNotifyStatus.values
                                        .map((tab) => Tab(
                                                icon: TabTitleNotification(
                                              tabSelected: tab,
                                              unSeenNoticationModel:
                                                  state.unSeenNoticationModel,
                                            )))
                                        .toList()),
                                Row(
                                  children: [
                                    for (var itemGiftType
                                        in TypeNotifyStatus.values)
                                      Expanded(
                                        child: (itemGiftType ==
                                                state.typeNotifyStatus)
                                            ? Container(
                                                height: 3,
                                                decoration: BoxDecoration(
                                                    gradient: MyGradient
                                                        .gradientMain),
                                              )
                                            : Container(),
                                      ),
                                  ],
                                )
                              ],
                            ),
                          ),
                          Expanded(
                            child: TabBarView(
                                physics: const NeverScrollableScrollPhysics(),
                                children: [
                                  ...TypeNotifyStatus.values
                                      .map((tab) => (state.status ==
                                              ListLoadStatus.loading)
                                          ? const Center(
                                              child:
                                                  CircularProgressIndicator(),
                                            )
                                          : (state.status ==
                                                  ListLoadStatus.loading)
                                              ? const Center(
                                                  child:
                                                      CircularProgressIndicator())
                                              : ComponentShowListNotification(
                                                  typeNotifyStatus:
                                                      state.typeNotifyStatus,
                                                  listData: state.list,
                                                ))
                                      .toList()
                                ]),
                          ),
                        ]),
                  ),
                ));
          },
        ),
      ),
    );
  }
}

class TabTitleNotification extends StatelessWidget {
  final TypeNotifyStatus tabSelected;
  final UnSeenNoticationModel unSeenNoticationModel;
  const TabTitleNotification(
      {super.key,
      required this.tabSelected,
      required this.unSeenNoticationModel});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotifyUnseenCubit, UnSeenNoticationModel>(
      builder: (context, state) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              tabSelected.value,
              style: MyTextStyle.title1.copyWith(
                  fontSize: 12,
                  color: const Color(0xFF333333),
                  fontWeight: FontWeight.w500,
                  height: 2.5),
            ),
            (tabSelected == TypeNotifyStatus.all &&
                    state.all != null &&
                    state.all! > 0)
                ? Container(
                    margin: const EdgeInsets.only(left: 8),
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                        color: const Color(0xFFFF3D00),
                        borderRadius: BorderRadius.circular(4)),
                  )
                : (tabSelected == TypeNotifyStatus.user &&
                        state.user != null &&
                        state.user! > 0)
                    ? Container(
                        margin: const EdgeInsets.only(left: 8),
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                            color: const Color(0xFFFF3D00),
                            borderRadius: BorderRadius.circular(4)),
                      )
                    : (tabSelected == TypeNotifyStatus.campaign &&
                            state.campaign != null &&
                            state.campaign! > 0)
                        ? Container(
                            margin: const EdgeInsets.only(left: 8),
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                                color: const Color(0xFFFF3D00),
                                borderRadius: BorderRadius.circular(4)),
                          )
                        : Container()
          ],
        );
      },
    );
  }
}
