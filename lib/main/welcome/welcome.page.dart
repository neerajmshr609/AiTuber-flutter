// ignore_for_file: use_build_context_synchronously, deprecated_member_use

import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import '../../constants/component/error.widget.dart';
import '../../constants/component/error/error.cubit.dart';
import '../../constants/component/loading/loading.cubit.dart';
import '../../main.router.constant.dart';
import '../login/login.cubit.dart';
import '../login/login.cubit.state.dart';
import 'component/button.login.by.id.dart';
import 'component/button.login.dart';
import 'component/button.register.dart';
import 'welcome.cubit.dart';
import 'welcome.cubit.state.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> with WidgetsBindingObserver {
  bool isActiveCall = false;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Container(
        decoration: BoxDecoration(
            image: DecorationImage(
                image: AssetImage(MyImageAsset.backgroundSplash),
                fit: BoxFit.cover)),
        child: SafeArea(
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: SizedBox(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(
                    child: Center(
                      child: Image.asset(
                        MyImageAsset.logo,
                        width: MediaQuery.of(context).size.width * 0.7,
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 60),
                        child: ButtonRegisterComponent(
                          onTap: () {
                            context.push(MainRouterPath.routerRegister);
                          },
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      BlocConsumer<LoginCubit, LoginCubitState>(
                        listener: (context, state) {
                          if (state.status == LoginStatus.loading) {
                            context.read<LoadingCubit>().makeLoading();
                          } else {
                            context.read<LoadingCubit>().makeNoneLoading();
                          }
                          if (state.status == LoginStatus.register) {
                            context.push(MainRouterPath.routerSnsRegister,
                                extra: state
                                    .responseModel.response?.profileSnsModel);
                          }
                          if (state.status == LoginStatus.error) {
                            context.read<ErrorCubit>().showDialog(
                                widgetShow: ErrorWidgetApp(
                                    errorModel:
                                        state.responseModel.errorModel!));
                          }
                        },
                        builder: (context, state) {
                          return Column(
                            children: [
                              ...ButtonLoginType.values
                                  .map((typeLogin) =>
                                      (typeLogin == ButtonLoginType.apple && Platform.isAndroid)
                                          ? const SizedBox.shrink()
                                          : Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 60,
                                                  right: 60,
                                                  bottom: 15),
                                              child: ButtonLoginComponent(
                                                type: typeLogin,
                                                onTap: () async {
                                                  context
                                                      .read<LoginCubit>()
                                                      .loginSns(typeLogin
                                                          .convertSnsLogin());
                                                },
                                              ),
                                            ))
                                  .toList(),
                            ],
                          );
                        },
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 60),
                        child: ButtonLoginByIdComponent(
                          onTap: () {
                            context.push(MainRouterPath.routerLogin);
                          },
                        ),
                      ),
                      const SizedBox(
                        height: 25,
                      ),
                      BlocBuilder<WelcomeCubit, WelcomeCubitState>(
                        builder: (context, state) {
                          return Padding(
                              padding: const EdgeInsets.only(
                                  left: 60, right: 60, bottom: 10),
                              child: Text.rich(
                                textAlign: TextAlign.center,
                                style: MyTextStyle.body1.copyWith(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: const Color(0xFFFFFFFF)),
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: MyString.btnTerms,
                                      style: MyTextStyle.body1.copyWith(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: const Color(0xFF952DFD),
                                        decoration: TextDecoration.underline,
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          context.push(MainRouterPath
                                              .routerTermsOfService);
                                        },
                                    ),
                                    const TextSpan(text: "と"),
                                    TextSpan(
                                      text: MyString.btnPrivate,
                                      style: MyTextStyle.body1.copyWith(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: const Color(0xFF952DFD),
                                        decoration: TextDecoration.underline,
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () async {
                                          context.push(
                                              MainRouterPath.routerPolicy);
                                        },
                                    ),
                                    const TextSpan(
                                        text:
                                            MyString.contentPageTermsOfService),
                                  ],
                                ),
                              ));
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
