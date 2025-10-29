// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/component/error.widget.dart';
import 'package:ivy_influencer/constants/component/error/error.cubit.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/main.router.constant.dart';
import 'package:ivy_influencer/main.router.dart';
import 'package:ivy_influencer/main/changepassword/component/dialog.noti.change.pass.success.dart';
import 'package:ivy_influencer/main/changepassword/component/layout.enter.new.password.dart';
import 'package:models/models.dart';

import '../../../constants/component/loading/loading.cubit.dart';
import 'forgot.password.change.pass.cubit.dart';
import 'forgot.password.change.pass.form.dart';

class ForgotPasswordChangePassPage extends StatelessWidget {
  final String email;
  const ForgotPasswordChangePassPage({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return LayoutenterNewPassword(
        formInput: Form(
            key: context.read<ForgotPasswordChangePassCubit>().keyFrom,
            child: const ForgotPasswordChangePassForm()),
        onTap: () async {
          FocusScope.of(context).requestFocus(FocusNode());
          context.read<LoadingCubit>().makeLoading();
          var isFormTrue =
              context.read<ForgotPasswordChangePassCubit>().checkForm();
          if (isFormTrue) {
            var formData = context.read<ForgotPasswordChangePassCubit>();
            ResponseModel<UserModel> responseUserModel = await context
                .read<ForgotPasswordChangePassCubit>()
                .forgotPasswordChangePass(
                  email: email,
                  pass: formData.passwordController.text,
                  passConfirm: formData.confirmPasswordController.text,
                );
            if (responseUserModel.response != null) {
              showDialog(
                barrierDismissible: false,
                context: context,
                builder: (context) => const DialogNotiChangePassSucces(),
              );
            } else if (responseUserModel.errorModel != null) {
              context.read<ErrorCubit>().showDialog(
                  widgetShow: ErrorWidgetApp(
                      errorModel: responseUserModel.errorModel!));
            }
          }
          context.read<LoadingCubit>().makeNoneLoading();
        });
  }
}

class DialogNotiChangePassSucces extends StatelessWidget {
  const DialogNotiChangePassSucces({super.key});

  @override
  Widget build(BuildContext context) {
    return LayOutDialog(
      title: MyString.titleNotiChangePassSucces,
      content: MyString.contentNotiChangePassSucces,
      onTap: () {
        context.popUntilPath(MainRouterPath.routerLogin);
      },
    );
  }
}
