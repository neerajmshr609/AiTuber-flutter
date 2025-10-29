// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/component/error/error.cubit.dart';
import 'package:ivy_influencer/constants/component/loading/loading.cubit.dart';
import 'package:ivy_influencer/main/changepassword/component/layout.enter.pin.code.dart';
import 'package:models/models.dart';

import '../../../constants/component/error.widget.dart';
import '../../../main.router.constant.dart';
import 'forgot.password.verify.code.cubit.dart';
import 'forgot.password.verify.code.cubit.state.dart';

class ForgotPasswordVerifyCodePage extends StatefulWidget {
  final String email;
  const ForgotPasswordVerifyCodePage({super.key, required this.email});

  @override
  State<ForgotPasswordVerifyCodePage> createState() =>
      _ForgotPasswordVerifyCodePageState();
}

class _ForgotPasswordVerifyCodePageState
    extends State<ForgotPasswordVerifyCodePage> {
  double widthPinField = 45;
  double heightPinField = 45;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ForgotPasswordVerifyCodeCubit,
        ForgotPasswordVerifyCodeState>(builder: (context, state) {
      return LayoutEnterPinCode(onCompleted: (pin) async {
        context.read<LoadingCubit>().makeLoading();
        ResponseModel<bool> responseModel = await context
            .read<ForgotPasswordVerifyCodeCubit>()
            .sendCodeForgotPass(
              email: widget.email,
              code: pin,
            );
        if (responseModel.response == true) {
          context.push(MainRouterPath.routerForgotPasswordChangePass,
              extra: widget.email);
        } else {
          context.read<ErrorCubit>().showDialog(
              widgetShow: ErrorWidgetApp(
                  errorModel: responseModel.errorModel ?? ErrorModel()));
        }
        context.read<LoadingCubit>().makeNoneLoading();
      });
    });
  }
}
