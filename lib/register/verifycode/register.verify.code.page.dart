// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/main.router.constant.dart';
import 'package:models/models.dart';
import 'package:pinput/pinput.dart';

import '../../constants/assets/image.asset.dart';
import '../../constants/component/error.widget.dart';
import '../../constants/component/error/error.cubit.dart';
import '../../constants/component/loading/loading.cubit.dart';
import '../../constants/strings/string.asset.dart';
import '../../constants/textstyle/text.style.asset.dart';
import 'register.verify.code.cubit.dart';
import 'register.verify.code.state.dart';

class RegisterVerifyCodePage extends StatefulWidget {
  final String email;
  const RegisterVerifyCodePage({super.key, required this.email});

  @override
  State<RegisterVerifyCodePage> createState() => _RegisterVerifyCodePageState();
}

class _RegisterVerifyCodePageState extends State<RegisterVerifyCodePage> {
  double widthPinField = 45;
  double heightPinField = 45;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(),
      body: BlocBuilder<RegisterVerifyCodeCubit, RegisterVerifyCodeState>(
          builder: (context, state) {
        return Scaffold(
          body: Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(MyImageAsset.backgroundRegister),
                    fit: BoxFit.cover)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 30, left: 20),
                  padding: const EdgeInsets.all(30),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      MyString.enterYourCode,
                      style: MyTextStyle.heading3.copyWith(color: Colors.white),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                Center(
                  child: Pinput(
                    length: 6,
                    defaultPinTheme: PinTheme(
                      width: widthPinField,
                      height: heightPinField,
                      textStyle: const TextStyle(
                          fontSize: 20,
                          color: Colors.white,
                          fontWeight: FontWeight.w600),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.2),
                            spreadRadius: 5,
                            blurRadius: 7,
                            offset: const Offset(0, 0),
                          ),
                        ],
                      ),
                    ),
                    focusedPinTheme: PinTheme(
                      width: widthPinField,
                      height: heightPinField,
                      textStyle: const TextStyle(
                          fontSize: 20,
                          color: Color.fromRGBO(0, 0, 0, 1),
                          fontWeight: FontWeight.w600),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                            color: const Color.fromARGB(255, 169, 169, 169),
                            width: 1),
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: const Color.fromARGB(255, 0, 0, 0)
                                .withOpacity(0.2),
                            spreadRadius: 5,
                            blurRadius: 7,
                            offset: const Offset(0, 0),
                          ),
                        ],
                      ),
                    ),
                    submittedPinTheme: PinTheme(
                      width: widthPinField,
                      height: heightPinField,
                      textStyle: const TextStyle(
                          fontSize: 20,
                          color: Color.fromRGBO(255, 255, 255, 1),
                          fontWeight: FontWeight.w600),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 228, 121, 255),
                        border: Border.all(
                            color: const Color.fromARGB(255, 254, 86, 246)),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                    showCursor: true,
                    onCompleted: (pin) async {
                      context.read<LoadingCubit>().makeLoading();
                      ResponseModel<UserModel> responseUserModel = await context
                          .read<RegisterVerifyCodeCubit>()
                          .sendCode(
                            email: widget.email,
                            code: pin,
                          );
                      if (responseUserModel.response != null) {
                        context.push(MainRouterPath.routerTutorial);
                      } else if (responseUserModel.errorModel != null) {
                        context.read<ErrorCubit>().showDialog(
                            widgetShow: ErrorWidgetApp(
                                errorModel: responseUserModel.errorModel!));
                      }
                      context.read<LoadingCubit>().makeNoneLoading();
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
