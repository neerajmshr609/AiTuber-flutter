// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/component/error/error.cubit.dart';
import 'package:ivy_influencer/constants/component/loading/loading.cubit.dart';
import 'package:ivy_influencer/main.router.constant.dart';
import 'package:ivy_influencer/main/changepassword/component/layout.enter.pin.code.dart';
import 'package:models/models.dart';

import '../../../constants/component/error.widget.dart';
import 'change.mail.verify.code.cubit.dart';
import 'change.mail.verify.code.cubit.state.dart';

class ChangeMailVerifyCodePage extends StatefulWidget {
  const ChangeMailVerifyCodePage({super.key});

  @override
  State<ChangeMailVerifyCodePage> createState() =>
      _ChangeMailVerifyCodePageState();
}

class _ChangeMailVerifyCodePageState extends State<ChangeMailVerifyCodePage> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChangeMailVerifyCodeCubit, ChangeMailVerifyCodeState>(
        builder: (context, state) {
      return LayoutEnterPinCode(
        onCompleted: (pin) async {
          context.read<LoadingCubit>().makeLoading();
          ResponseModel<bool> responseModel = await context
              .read<ChangeMailVerifyCodeCubit>()
              .sendCodeChangeMail(
                code: pin,
              );
          if (responseModel.response == true) {
            context.push(
              MainRouterPath.routerChangeMailSuccess,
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
