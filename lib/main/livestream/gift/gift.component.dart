// ignore_for_file: use_build_context_synchronously, unrelated_type_equality_checks

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/constants/color/color.asset.dart';
import 'package:ivy_influencer/constants/component/error.widget.dart';
import 'package:ivy_influencer/constants/component/error/error.cubit.dart';
import 'package:ivy_influencer/constants/gradient/my.gradient.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/main.router.constant.dart';
import 'package:ivy_influencer/main/livestream/gift/component/gift.item.dart';
import 'package:models/models.dart';
import 'package:repository_authentication/authentication.repository.dart';

import 'component/gift.tab.dart';
import 'gift.cubit.dart';
import 'gift.cubit.state.dart';

class GiftComponent extends StatefulWidget {
  final BuildContext contextMain;
  const GiftComponent({super.key, required this.contextMain});

  @override
  State<GiftComponent> createState() => _GiftComponentState();
}

class _GiftComponentState extends State<GiftComponent> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<GiftCubit, GiftCubitState>(
      builder: (context, state) {
        return SizedBox(
            height: 370,
            child: Column(
              children: [
                Expanded(
                  child: (state.listGiftType.isNotEmpty)
                      ? DefaultTabController(
                          length: 3,
                          child: Container(
                            color: Colors.white,
                            width: double.infinity,
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Container(
                                padding: const EdgeInsets.only(left: 5, right: 5),
                                decoration: const BoxDecoration(
                                    color: Colors.white, border: Border(bottom: BorderSide(width: 1, color: Color(0xffb9aebc)))),
                                child: Stack(
                                  alignment: AlignmentDirectional.bottomCenter,
                                  children: [
                                    TabBar(
                                        onTap: (value) {
                                          context.read<GiftCubit>().getlistGift(state.listGiftType[value]);
                                        },
                                        labelColor: Colors.black,
                                        labelStyle: MyTextStyle.title1
                                            .copyWith(fontSize: 12, color: MyColor.colorText, fontWeight: FontWeight.w500),
                                        unselectedLabelStyle: MyTextStyle.title1
                                            .copyWith(fontSize: 12, color: MyColor.colorText, fontWeight: FontWeight.w500),
                                        labelPadding: EdgeInsets.zero,
                                        indicatorWeight: 0.1,
                                        indicatorColor: const Color(0xff9190ed).withOpacity(0),
                                        // indicatorWeight: 4,s
                                        tabs: state.listGiftType.map((tab) => Tab(icon: Text(tab.name ?? ""))).toList()),
                                    Row(
                                      children: [
                                        for (var itemGiftType in state.listGiftType)
                                          Expanded(
                                            child: (itemGiftType == state.selectedGiftType)
                                                ? Container(
                                                    height: 3,
                                                    decoration: BoxDecoration(gradient: MyGradient.gradientMain),
                                                  )
                                                : Container(),
                                          ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                              Expanded(
                                child: TabBarView(physics: const NeverScrollableScrollPhysics(), children: [
                                  ...TabGift.values
                                      .map((tab) => TapViewGit(
                                            listGift: state.listGift,
                                          ))
                                      .toList()
                                ]),
                              ),
                            ]),
                          ),
                        )
                      : Container(),
                ),
                Container(
                  padding: const EdgeInsets.only(left: 30, right: 30),
                  height: 91,
                  decoration: const BoxDecoration(color: Colors.white),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text.rich(
                            TextSpan(text: '持っている', children: [
                              TextSpan(
                                text: "ルビー",
                                style: MyTextStyle.body1.copyWith(fontSize: 14, fontWeight: FontWeight.w900, color: Colors.black),
                              )
                            ]),
                            style: MyTextStyle.body1.copyWith(fontSize: 10, fontWeight: FontWeight.w500, color: Colors.black),
                          ),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              Image.asset(
                                MyImageAsset.iconCoin,
                                width: 40,
                                height: 24,
                                fit: BoxFit.cover,
                              ),
                              Text(("${context.read<AuthenticationRepository>().currentUser?.totalPoint()}").toString(),
                                  style: const TextStyle(fontSize: 29, color: Colors.black, fontWeight: FontWeight.w500)),
                            ],
                          ),
                        ],
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 105,
                            height: 36,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              gradient: const LinearGradient(
                                colors: [Color(0xffa139ef), Color(0xffdb73b9)], // Mảng màu để tạo dốc
                              ),
                            ),
                            child: InkWell(
                              onTap: () {
                                widget.contextMain.push<bool>(MainRouterPath.routerBuyPoint);
                              },
                              child: Center(
                                child: Text(
                                  MyString.btnBuyPoint,
                                  style: MyTextStyle.title1.copyWith(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w700),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                )
              ],
            ));
      },
      listener: (BuildContext context, GiftCubitState state) async {
        if (state.sendGiftStatus == SendGiftStatus.success) {
          ScaffoldMessenger.of(widget.contextMain).showSnackBar(
            SnackBar(
              backgroundColor: const Color.fromARGB(194, 45, 45, 45),
              content: Text(
                MyString.sendGiftSuccess,
                textAlign: TextAlign.center,
                style: MyTextStyle.body1.copyWith(
                  fontSize: 19,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
          );
          return context.pop(true);
        }
        if (state.sendGiftStatus == SendGiftStatus.notEnoughPoints) {
          var isAgree = await widget.contextMain.push<bool>(MainRouterPath.routerBuyPoint, extra: state.giftSelected);
          if (isAgree == true) {
            context.read<GiftCubit>().giveGift(giftModel: state.giftSelected!);
          }
        }
        if (state.sendGiftStatus == SendGiftStatus.error) {
          context.read<ErrorCubit>().showDialog(widgetShow: ErrorWidgetApp(errorModel: ErrorModel()));
        }
      },
    );
  }
}

class TapViewGit extends StatelessWidget {
  final List<GiftLiveStreamModel> listGift;
  const TapViewGit({super.key, required this.listGift});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(color: Color(0xfff7e8fa)),
      padding: const EdgeInsets.all(10),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            childAspectRatio: 9 / 10, crossAxisCount: 3, mainAxisSpacing: 5, crossAxisSpacing: 10),
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: listGift.length,
        itemBuilder: (context, index) {
          var gift = listGift[index];
          return ButtonNotClickMulti(
            onTap: () async {
              context.read<GiftCubit>().giveGift(giftModel: gift);
            },
            child: GiftIteam(
              gift: gift,
            ),
          );
        },
      ),
    );
  }
}
