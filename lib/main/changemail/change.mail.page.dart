// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/bottonback.dart';
import 'package:ivy_influencer/constants/component/error.widget.dart';
import 'package:ivy_influencer/constants/component/error/error.cubit.dart';
import 'package:ivy_influencer/constants/component/loading/loading.cubit.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/main.router.constant.dart';
import 'package:models/models.dart';
import '../../constants/assets/image.asset.dart';
import '../../constants/strings/string.asset.dart';
import 'change.mail.cubit.dart';
import 'change.mail.cubit.state.dart';
import 'change.mail.form.dart';
import 'component/button.change.mail.dart';

class ChangeMailPage extends StatelessWidget {
  const ChangeMailPage({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChangeMailCubit, ChangeMailCubitState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            toolbarHeight: 40,
            shadowColor: Colors.transparent,
            backgroundColor: const Color.fromARGB(255, 0, 0, 0),
            flexibleSpace: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: <Color>[Color(0xff9190ed), Color(0xfff8c3d3)]),
              ),
            ),
            leading: const BuottonBackComponent(),
            centerTitle: true,
            title: const Text(
              MyString.changeMail,
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 14),
            ),
            actions: const [
              SizedBox(
                width: 44,
              )
            ],
          ),
          body: Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    const SizedBox(height: 30),
                    SizedBox(
                        width: 144,
                        height: 140,
                        child: Image.asset(
                          MyImageAsset.avatarBack,
                          fit: BoxFit.contain,
                        )),
                    Container(
                        margin: const EdgeInsets.only(
                            top: 25, right: 30, left: 30, bottom: 20),
                        child: Text(
                          MyString.titleEmail,
                          style: MyTextStyle.body1.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xff333333)),
                        )),
                    Form(
                        key: context.read<ChangeMailCubit>().keyFrom,
                        child: const ChangeMailForm()),
                    const SizedBox(height: 20),
                  ],
                ),
                BuottonChangeMail(
                  title: MyString.btnSendMail,
                  onTap: () async {
                    FocusScope.of(context).requestFocus(FocusNode());
                    context.read<LoadingCubit>().makeLoading();
                    var isFormTrue =
                        context.read<ChangeMailCubit>().checkForm();
                    if (isFormTrue) {
                      var formData = context.read<ChangeMailCubit>();
                      try {
                        ResponseModel<bool> responseData =
                            await context.read<ChangeMailCubit>().senMailNew(
                                  email: formData.emailController.text,
                                );
                        if (responseData.response == true) {
                          context.push(MainRouterPath.routerChangeMailVerify);
                        } else {
                          context.read<ErrorCubit>().showDialog(
                              widgetShow: ErrorWidgetApp(
                                  errorModel:
                                      responseData.errorModel ?? ErrorModel()));
                        }
                      } catch (e) {
                        context.read<ErrorCubit>().showDialog(
                            widgetShow:
                                ErrorWidgetApp(errorModel: ErrorModel()));
                      }
                    }
                    context.read<LoadingCubit>().makeNoneLoading();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
