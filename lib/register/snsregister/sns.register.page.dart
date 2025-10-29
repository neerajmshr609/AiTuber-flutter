// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/register/steptwo/component/layout.step.two.dart';
import 'package:ivy_influencer/register/steptwo/steptwo.cubit.state.dart';
import 'package:models/models.dart';

import '../../constants/component/error.widget.dart';
import '../../constants/component/error/error.cubit.dart';
import '../../constants/component/loading/loading.cubit.dart';
import '../../main.router.constant.dart';
import '../register.cubit.dart';
import 'sns.register.cubit.dart';

class SnsRegisterPage extends StatelessWidget {
  const SnsRegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SnsRegisterCubit, SteptwoCubitState>(
      builder: (context, state) {
        return LayoutRegisterStepTwo(
          selectGender: state.gender,
          date: state.date,
          cubit: context.read<SnsRegisterCubit>(),
          onTapAccess: () async {
            context.read<LoadingCubit>().makeLoading();
            var isFormTrue = context.read<SnsRegisterCubit>().checkForm();
            if (isFormTrue) {
              var snsRegisterCubit = context.read<SnsRegisterCubit>();
              ResponseModel<UserModel> response = await context
                  .read<RegisterCubit>()
                  .registerSns(snsRegisterCubit);
              if (response.response != null) {
                context.push(MainRouterPath.routerTutorial);
              } else {
                context.read<ErrorCubit>().showDialog(
                    widgetShow: ErrorWidgetApp(
                        errorModel: ErrorModel(
                            title: response.errorModel?.title,
                            content: response.errorModel?.title)));
              }
            }
            context.read<LoadingCubit>().makeNoneLoading();
          },
          onTapBack: () {
            context.pop();
          },
        );
      },
    );
  }
}

enum TypeFileAvatar { initial, url, file }
