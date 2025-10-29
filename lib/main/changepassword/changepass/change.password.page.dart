// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/component/error.widget.dart';
import 'package:ivy_influencer/constants/component/error/error.cubit.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/main.router.constant.dart';
import 'package:ivy_influencer/main.router.dart';
import 'package:ivy_influencer/main/changepassword/component/layout.enter.new.password.dart';
import 'package:models/models.dart';

import '../../../constants/component/loading/loading.cubit.dart';
import '../component/dialog.noti.change.pass.success.dart';
import 'change.passpass.form.dart';
import 'change.password.cubit.dart';

class ChangePasswordPage extends StatelessWidget {
  const ChangePasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutenterNewPassword(
      onTap: () async {
        FocusScope.of(context).requestFocus(FocusNode());
        context.read<LoadingCubit>().makeLoading();
        var isFormTrue = context.read<ChangePasswordCubit>().checkForm();
        if (isFormTrue) {
          var formData = context.read<ChangePasswordCubit>();
          ResponseModel<bool> responseUserModel =
              await context.read<ChangePasswordCubit>().changePassword(
                    pass: formData.passwordController.text,
                    passConfirm: formData.confirmPasswordController.text,
                  );
          if (responseUserModel.response == true) {
            showDialog(
              barrierDismissible: false,
              context: context,
              builder: (context) => const DialogNotiChangePassSucces(),
            );
          } else if (responseUserModel.errorModel != null) {
            context.read<ErrorCubit>().showDialog(
                widgetShow:
                    ErrorWidgetApp(errorModel: responseUserModel.errorModel!));
          }
        }
        context.read<LoadingCubit>().makeNoneLoading();
      },
      formInput: Form(
          key: context.read<ChangePasswordCubit>().keyFrom,
          child: const ChangePasswordForm()),
    );
  }
}

class DialogNotiChangePassSucces extends StatelessWidget {
  const DialogNotiChangePassSucces({super.key});

  @override
  Widget build(BuildContext context) {
    return LayOutDialog(
      title: MyString.titleNotiChangePassSucces,
      content: MyString.notiChangePassSucces,
      onTap: () {
        context.popUntilPath(MainRouterPath.routerMain);
      },
    );
  }
}
