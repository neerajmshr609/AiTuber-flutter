// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/boxshadown/box.shadown.dart';
import 'package:ivy_influencer/constants/component/error.widget.dart';
import 'package:ivy_influencer/constants/gradient/gradient.text.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/main.router.constant.dart';
import 'package:ivy_influencer/main/main.cubit.dart';
import 'package:models/models.dart';

import '../../constants/assets/image.asset.dart';
import '../../constants/button.not.click.multi.dart';
import '../../constants/component/error/error.cubit.dart';
import '../../constants/component/loading/loading.cubit.dart';
import '../../constants/strings/string.asset.dart';
import 'login.cubit.dart';
import 'login.cubit.state.dart';
import 'login.form.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginCubitState>(
      builder: (context, state) {
        return Container(
          decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage(MyImageAsset.backgroundRegister),
                  fit: BoxFit.cover)),
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: ButtonNotClickMulti(
              onTap: () {
                FocusScope.of(context).requestFocus(FocusNode());
              },
              child: SizedBox(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(
                                top: MediaQuery.of(context).size.height * 0.05),
                            child: Text(
                              MyString.btnLogin,
                              style: MyTextStyle.heading3
                                  .copyWith(color: Colors.white),
                            ),
                          ),
                          SizedBox(
                              height: MediaQuery.of(context).size.height * 0.1),
                          SizedBox(
                              width: 144,
                              height: 140,
                              child: Image.asset(
                                MyImageAsset.avatarlogin,
                                fit: BoxFit.contain,
                              )),
                          const SizedBox(height: 20),
                          Form(
                              key: context.read<LoginCubit>().keyFrom,
                              child: const LoginForm()),
                          const SizedBox(height: 10),
                          InkWell(
                              onTap: () {
                                context
                                    .push(MainRouterPath.routerForgotPassword);
                              },
                              child: Text(
                                MyString.btnForgotPassTitle,
                                style: MyTextStyle.heading5.copyWith(
                                  color: Colors.white,
                                  fontSize: 15,
                                  decoration: TextDecoration.underline,
                                  decorationColor: Colors.white,
                                ),
                              )),
                        ],
                      ),
                      SizedBox(
                          height: MediaQuery.of(context).size.height * 0.1),
                      ButtonNotClickMulti(
                        onTap: () async {
                          context.read<LoadingCubit>().makeLoading();

                          var isFormTrue =
                              context.read<LoginCubit>().checkForm();
                          if (isFormTrue) {
                            var formData = context.read<LoginCubit>();
                            ResponseModel<UserModel> responseUserModel =
                                await context.read<LoginCubit>().loginById(
                                      email: formData.emailController.text,
                                      pass: formData.passwordController.text,
                                    );
                            if (responseUserModel.errorModel != null) {
                              context.read<ErrorCubit>().showDialog(
                                  widgetShow: ErrorWidgetApp(
                                      errorModel:
                                          responseUserModel.errorModel!));
                            }
                          }
                          context.read<LoadingCubit>().makeNoneLoading();
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [MyBoxShadow.shadowButton],
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          alignment: Alignment.center,
                          margin: EdgeInsets.only(
                            left: 20,
                            right: 20,
                          ),
                          child: GradientText(MyString.btnLogin,
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFFa136f0),
                                  Color(0xFFe278b1),
                                ],
                                stops: [0.5, 1],
                                transform: GradientRotation(120),
                              ),
                              style: MyTextStyle.liveStreamTextButton.copyWith(
                                  fontSize: 17, fontWeight: FontWeight.w700)),
                        ),
                      ),
                      ButtonNotClickMulti(
                        onTap: () {
                          context.pop();
                        },
                        child: Container(
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [MyBoxShadow.shadowButton]),
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          alignment: Alignment.center,
                          margin: const EdgeInsets.symmetric(
                              vertical: 5, horizontal: 20),
                          child: Text(MyString.backButton,
                              style: MyTextStyle.liveStreamTextButton.copyWith(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                  color: const Color(0xff333333))),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
