// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/main.router.constant.dart';
import 'package:ivy_influencer/main/cubit/notifyunseen/notify.unseen.cubit.dart';
import 'package:models/models.dart';

import 'list.notification.cubit.dart';

class ComponentShowListNotification extends StatelessWidget {
  final TypeNotifyStatus typeNotifyStatus;
  final List<NoticationModel> listData;
  const ComponentShowListNotification(
      {super.key, required this.listData, required this.typeNotifyStatus});

  @override
  Widget build(BuildContext context) {
    return (listData.isEmpty)
        ? Container(
            padding: const EdgeInsets.all(40),
            height: MediaQuery.of(context).size.height,
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height * 0.15),
                ),
                SizedBox(
                    width: 100,
                    height: 100,
                    child: Image.asset(
                        (typeNotifyStatus == TypeNotifyStatus.campaign)
                            ? MyImageAsset.noNotificationCampaign
                            : MyImageAsset.noNotificationUser)),
                const SizedBox(height: 40),
                Text(
                  (typeNotifyStatus == TypeNotifyStatus.campaign)
                      ? MyString.noNotificationCampaign
                      : MyString.noNotificationUser,
                  textAlign: TextAlign.center,
                  style: MyTextStyle.body1.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF333333)),
                )
              ],
            ),
          )
        : SizedBox(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: ListView.builder(
              controller:
                  context.read<ListNotificationCubit>().scrollController,
              itemBuilder: (BuildContext context, int index) {
                return ItemNotification(
                  noticationModel: listData[index],
                  index: index,
                );
              },
              padding: EdgeInsets.zero,
              itemCount: listData.length,
            ),
          );
  }
}

class ItemNotification extends StatelessWidget {
  final NoticationModel noticationModel;
  final int index;
  const ItemNotification(
      {super.key, required this.noticationModel, required this.index});

  @override
  Widget build(BuildContext context) {
    return ButtonNotClickMulti(
      onTap: () async {
        if (noticationModel.readStatus == ReadStatus.unread) {
          await context
              .read<ListNotificationCubit>()
              .readNotification(noticationModel, index);
          context.read<NotifyUnseenCubit>().getUnSeeenNotification();
        }
        context.push(MainRouterPath.routerDetailNotification,
            extra: noticationModel);
      },
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: (noticationModel.readStatus == ReadStatus.unread)
                  ? const Color(0xFFF7E8FA)
                  : Colors.white,
            ),
            padding:
                const EdgeInsets.only(top: 20, bottom: 20, left: 30, right: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                        child: Text(
                      noticationModel.message ?? "",
                      overflow: TextOverflow.ellipsis,
                      style: MyTextStyle.body1
                          .copyWith(fontSize: 14, fontWeight: FontWeight.w500),
                    ))
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  noticationModel.createdAt != null
                      ? DateFormat('yyyy/MM/dd    HH:mm').format(
                          DateTime.parse(noticationModel.createdAt ?? "")
                              .toLocal())
                      : "",
                  style: MyTextStyle.body1.copyWith(
                      fontSize: 8,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF333333)),
                )
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.only(left: 20, right: 20),
            decoration: const BoxDecoration(
                border: Border(
                    bottom: BorderSide(width: 1, color: Color(0xFF666666)))),
          )
        ],
      ),
    );
  }
}
