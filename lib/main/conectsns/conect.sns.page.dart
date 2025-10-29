// ignore_for_file: prefer_const_constructors, use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/bottonback.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/constants/color/color.asset.dart';
import 'package:ivy_influencer/constants/component/error.widget.dart';
import 'package:ivy_influencer/constants/component/error/error.cubit.dart';
import 'package:ivy_influencer/constants/component/loading/loading.cubit.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:models/models.dart';

import 'conect.sns.cubit.dart';
import 'conect.sns.cubit.state.dart';
import 'dialog.choonse.conect.dart';
import 'dialog.deleta.conect.dart';

class ConectSnsPage extends StatelessWidget {
  const ConectSnsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage(MyImageAsset.backgroundRegister))),
      child: BlocConsumer<ConectSnsCubit, ConectSnsCubitState>(
        listener: (context, state) {
          if (state.status == ConectSnsStatus.loading) {
            context.read<LoadingCubit>().makeLoading();
          } else {
            context.read<LoadingCubit>().makeNoneLoading();
          }
          if (state.status == ConectSnsStatus.error) {
            context.read<ErrorCubit>().showDialog(
                widgetShow: ErrorWidgetApp(
                    errorModel: ErrorModel(
                        title: MyString.notiErrorConection(
                            state.snsLogin?.text ?? ""))));
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              toolbarHeight: 40,
              shadowColor: Colors.transparent,
              backgroundColor: Colors.transparent,
              leading: const BuottonBackComponent(),
              leadingWidth: 50,
              title: Text(
                MyString.titlePaeConectionSns,
                style: MyTextStyle.body1.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Colors.white),
              ),
              centerTitle: true,
              actions: const [
                SizedBox(
                  width: 44,
                )
              ],
            ),
            body: Container(
              decoration: const BoxDecoration(color: Colors.white),
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              padding: const EdgeInsets.all(15),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 10),
                    Text(
                      MyString.titlePaeConectionSns,
                      style: MyTextStyle.body1.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Colors.black),
                    ),
                    SizedBox(height: 10),
                    ...state.listConectSnsModel
                        .map((element) => IteamConectSns(
                            conectSnsModel: element,
                            isEnd:
                                element.id == state.listConectSnsModel.last.id))
                        .toList()
                  ],
                ),
              ),
            ),
            bottomNavigationBar: Container(
              height: 70,
              padding: EdgeInsets.only(bottom: 20, left: 30, right: 30),
              decoration: BoxDecoration(
                color: Colors.white,
              ),
              child: Container(
                width: MediaQuery.of(context).size.width * 0.65,
                decoration: BoxDecoration(
                    // color: MyColor.colorStart,
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xffa139ef),
                        Color(0xffdb73b9)
                      ], // Mảng màu để tạo dốc
                    ),
                    borderRadius: BorderRadius.circular(25)),
                child: InkWell(
                  onTap: () async {
                    var response = await showModalBottomSheet<SnsLogin>(
                      context: context,
                      builder: (BuildContext context) {
                        return const DialogConectSnsWidget();
                      },
                    );

                    if (response != null) {
                      context.read<ConectSnsCubit>().selectedSnsLogin(response);
                      context.read<ConectSnsCubit>().handleConectSns(response);
                    }
                  },
                  child: Center(
                    child: Text(
                      MyString.btnContentSns,
                      style: MyTextStyle.heading5.copyWith(
                          fontSize: 16,
                          color: MyColor.neutralBackground,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class IteamConectSns extends StatelessWidget {
  final ConectSnsModel conectSnsModel;
  final bool isEnd;
  const IteamConectSns(
      {super.key, required this.conectSnsModel, required this.isEnd});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: isEnd
            ? null
            : Border(bottom: BorderSide(width: 1, color: Colors.grey)),
      ),
      padding: EdgeInsets.only(top: 10, bottom: 10),
      child: Row(
        children: [
          SizedBox(width: 20),
          ClipOval(
            child: Container(
              width: 40,
              height: 40,
              padding: EdgeInsets.all(3),
              decoration: BoxDecoration(
                  border: Border.all(width: 1, color: Colors.grey),
                  borderRadius: BorderRadius.circular(25)),
              child: SnsLogin.values
                      .map((e) => e.text)
                      .contains(conectSnsModel.snsLogin)
                  ? Image.asset(
                      SnsLogin.values
                          .firstWhere((element) =>
                              element.text == conectSnsModel.snsLogin)
                          .iconAsset,
                      fit: BoxFit.contain,
                    )
                  : SizedBox(),
            ),
          ),
          SizedBox(width: 20),
          Expanded(
            child: Text(
              conectSnsModel.name ?? "",
              style: MyTextStyle.body1
                  .copyWith(fontSize: 14, fontWeight: FontWeight.w500),
            ),
          ),
          SizedBox(width: 10),
          (conectSnsModel.isAdmin != true)
              ? ButtonNotClickMulti(
                  onTap: () async {
                    var isAgree = await showDialog<bool>(
                      context: context,
                      builder: (context) => DiaLogComfirmDelete(
                        name: conectSnsModel.snsLogin ?? "",
                      ),
                    );
                    if (isAgree == true) {
                      context.read<LoadingCubit>().makeLoading();
                      var responseDisconnectSns = await context
                          .read<ConectSnsCubit>()
                          .disConectSns(conectSnsModel.id ?? 0);
                      if (!responseDisconnectSns) {
                        context.read<ErrorCubit>().showDialog(
                            widgetShow: ErrorWidgetApp(
                                errorModel: ErrorModel(
                                    title: MyString.notiErrorDisconection)));
                      }

                      context.read<LoadingCubit>().makeNoneLoading();
                    }
                  },
                  child: Container(
                    width: 70,
                    height: 30,
                    decoration: BoxDecoration(
                        color: Color(0xffa139ef),
                        borderRadius: BorderRadius.circular(15)),
                    child: Center(
                      child: Text(
                        MyString.cancelContentSns,
                        style: MyTextStyle.body1.copyWith(
                            color: Colors.white, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                )
              : SizedBox.shrink()
        ],
      ),
    );
  }
}
