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
import 'change.password.verify.code.cubit.dart';
import 'change.password.verify.code.cubit.state.dart';

class ChangePasswordVerifyCodePage extends StatefulWidget {
  const ChangePasswordVerifyCodePage({super.key});

  @override
  State<ChangePasswordVerifyCodePage> createState() =>
      _ChangePasswordVerifyCodePageState();
}

class _ChangePasswordVerifyCodePageState
    extends State<ChangePasswordVerifyCodePage> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChangePasswordVerifyCodeCubit,
        ChangePasswordVerifyCodeState>(builder: (context, state) {
      return LayoutEnterPinCode(
        onCompleted: (pin) async {
          context.read<LoadingCubit>().makeLoading();
          ResponseModel<bool> responseModel = await context
              .read<ChangePasswordVerifyCodeCubit>()
              .sendCodeChangePass(
                code: pin,
              );
          if (responseModel.response == true) {
            context.push(
              MainRouterPath.routerChangePasswords,
            );
          } else {
            context.read<ErrorCubit>().showDialog(
                widgetShow: ErrorWidgetApp(
                    errorModel: responseModel.errorModel ?? ErrorModel()));
          }
          context.read<LoadingCubit>().makeNoneLoading();
        },
      );
    });
  }
}
