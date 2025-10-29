// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/constants/choose.image.on.click.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:ivy_influencer/register/stepone/stepone.cubit.dart';
import 'package:ivy_influencer/register/steptwo/component/layout.step.two.dart';
import 'package:models/models.dart';

import '../../constants/component/error.widget.dart';
import '../../constants/component/error/error.cubit.dart';
import '../../constants/component/loading/loading.cubit.dart';
import '../../main.router.constant.dart';
import '../register.cubit.dart';
import 'steptwo.cubit.dart';
import 'steptwo.cubit.state.dart';

class SteptwoPage extends StatelessWidget {
  const SteptwoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SteptwoCubit, SteptwoCubitState>(
      listener: (context, state) async {
        if (state.status == SteptwoStatus.cacheRegister) {
          var imagePick = await context.push(
              MainRouterPath.routerChooseImagePage,
              extra: ParamChooseImage(
                  cacheRegisterModel:
                      context.read<SteptwoCubit>().dataCacheRegister));
          if (imagePick != null) {
            context.read<SteptwoCubit>().updateAvarFile(imagePick);
          }
        }
      },
      builder: (context, state) {
        return ButtonNotClickMulti(
          onTap: () {
            FocusScope.of(context).requestFocus(FocusNode());
          },
          child: LayoutRegisterStepTwo(
            selectGender: state.gender,
            date: state.date,
            cubit: context.read<SteptwoCubit>(),
            showComponent: true,
            onTapAccess: () async {
              MySharedPreferences.cleanCacheRegister();
              context.read<LoadingCubit>().makeLoading();
              var isFormTrue = context.read<SteptwoCubit>().checkForm();
              if (isFormTrue) {
                var formOne = context.read<SteponeCubit>();
                var formTwo = context.read<SteptwoCubit>();
                ResponseModel<ResponseStatusModel> response = await context
                    .read<RegisterCubit>()
                    .register(formOne, formTwo);
                if (response.response?.status == ResponseStatus.success) {
                  context.push(MainRouterPath.routerRegisterVerify,
                      extra: formOne.emailController.text);
                } else {
                  context.read<ErrorCubit>().showDialog(
                      widgetShow: ErrorWidgetApp(
                          errorModel: ErrorModel(
                              title: response.response?.message,
                              content: response.response?.message)));
                }
              }
              context.read<LoadingCubit>().makeNoneLoading();
            },
            onTapBack: () {
              context.read<RegisterCubit>().goBackOne();
            },
          ),
        );
      },
    );
  }
}
