// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/component/error.widget.dart';
import 'package:ivy_influencer/main.router.constant.dart';
import 'package:ivy_influencer/main/changepassword/component/layout.enter.email.dart';
import 'package:models/models.dart';
import '../../constants/component/error/error.cubit.dart';
import '../../constants/component/loading/loading.cubit.dart';
import 'forgot.password.cubit.dart';
import 'forgot.pasword.cubit.state.dart';
import 'forgot.pasword.form.dart';

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ForgotPasswordCubit, ForgotPasswordCubitState>(
      builder: (context, state) {
        return LayoutInputEmail(
          formInput: Form(
              key: context.read<ForgotPasswordCubit>().keyFrom,
              child: const ForgotPasswordForm()),
          onTap: () async {
            FocusScope.of(context).requestFocus(FocusNode());
            context.read<LoadingCubit>().makeLoading();
            var isFormTrue = context.read<ForgotPasswordCubit>().checkForm();
            if (isFormTrue) {
              var formData = context.read<ForgotPasswordCubit>();
              try {
                ResponseModel<bool> responseData =
                    await context.read<ForgotPasswordCubit>().senMailForgotPass(
                          email: formData.emailController.text,
                        );
                if (responseData.response == true) {
                  context.push(MainRouterPath.routerForgotPassVerify,
                      extra: formData.emailController.text);
                } else {
                  context.read<ErrorCubit>().showDialog(
                      widgetShow: ErrorWidgetApp(
                          errorModel: responseData.errorModel ?? ErrorModel()));
                }
              } catch (e) {
                context.read<ErrorCubit>().showDialog(
                    widgetShow: ErrorWidgetApp(errorModel: ErrorModel()));
              }
            }
            context.read<LoadingCubit>().makeNoneLoading();
          },
        );
      },
    );
  }
}
