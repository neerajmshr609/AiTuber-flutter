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
import 'request.change.password.cubit.dart';
import 'request.change.pasword.cubit.state.dart';
import 'request.change.pasword.form.dart';

class RequestChangePasswordPage extends StatelessWidget {
  const RequestChangePasswordPage({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RequestChangePasswordCubit,
        RequestChangePasswordCubitState>(
      builder: (context, state) {
        return LayoutInputEmail(
          formInput: Form(
              key: context.read<RequestChangePasswordCubit>().keyFrom,
              child: const RequestChangePasswordForm()),
          onTap: () async {
            FocusScope.of(context).requestFocus(FocusNode());
            context.read<LoadingCubit>().makeLoading();
            var isFormTrue =
                context.read<RequestChangePasswordCubit>().checkForm();
            if (isFormTrue) {
              var formData = context.read<RequestChangePasswordCubit>();
              try {
                ResponseModel<bool> responseData = await context
                    .read<RequestChangePasswordCubit>()
                    .senMailChangePass(
                      email: formData.emailController.text,
                    );
                if (responseData.response == true) {
                  context.push(MainRouterPath.routerChangePassVerify);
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
