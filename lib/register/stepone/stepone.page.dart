import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/boxshadown/box.shadown.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/constants/gradient/gradient.text.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/register/stepone/stepone.cubit.state.dart';
import 'package:models/models.dart';

import '../../constants/strings/string.asset.dart';
import '../component/step.component.dart';
import '../register.cubit.dart';
import 'stepone.cubit.dart';
import 'stepone.form.dart';

class SteponePage extends StatelessWidget {
  const SteponePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SteponeCubit, SteponeCubitState>(
      listener: (context, state) {
        if (state.status == SteponeStatus.cacheRegister) {
          context.read<RegisterCubit>().goStepTwo(CacheRegisterModel(
              email: context.read<SteponeCubit>().emailController.text,
              password: context.read<SteponeCubit>().passwordController.text));
        }
      },
      builder: (context, state) {
        return Container(
          decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage(MyImageAsset.backgroundRegisterStepOne),
                  fit: BoxFit.cover)),
          child: ButtonNotClickMulti(
            onTap: () {
              FocusScope.of(context).requestFocus(FocusNode());
            },
            child: Scaffold(
              backgroundColor: Colors.transparent,
              body: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.1,
                    ),
                    Text(
                      MyString.titleRegisterStepOne,
                      style: MyTextStyle.heading3.copyWith(
                          color: Colors.white,
                          fontSize: 25,
                          fontWeight: FontWeight.w700),
                    ),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.03,
                    ),
                    const StepComponent(),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.03,
                    ),
                    SizedBox(
                        width: 144,
                        height: 140,
                        child: Image.asset(
                          MyImageAsset.avatarStep1,
                          fit: BoxFit.contain,
                        )),
                    const SizedBox(
                      height: 30,
                    ),
                    Form(
                        key: context.read<SteponeCubit>().keyFrom,
                        child: const StepOneForm()),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.05,
                    ),
                    ButtonNotClickMulti(
                      onTap: () {
                        var isFormTrue =
                            context.read<SteponeCubit>().checkForm();
                        if (isFormTrue) {
                          context.read<RegisterCubit>().goStepTwo(
                              CacheRegisterModel(
                                  email: context
                                      .read<SteponeCubit>()
                                      .emailController
                                      .text,
                                  password: context
                                      .read<SteponeCubit>()
                                      .passwordController
                                      .text));
                        }
                      },
                      child: Container(
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [MyBoxShadow.shadowButton]),
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        alignment: Alignment.center,
                        margin: const EdgeInsets.symmetric(
                            vertical: 5, horizontal: 20),
                        child: GradientText(MyString.acceptButton,
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFFa136f0),
                                Color(0xFFe278b1),
                              ],
                              stops: [0.5, 1],
                              transform: GradientRotation(120),
                            ),
                            style: MyTextStyle.liveStreamTextButton.copyWith(
                                fontSize: 17, fontWeight: FontWeight.w700)),
                      ),
                    ),
                    ButtonNotClickMulti(
                      onTap: () {
                        context.pop();
                      },
                      child: Container(
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [MyBoxShadow.shadowButton]),
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        alignment: Alignment.center,
                        margin: const EdgeInsets.symmetric(
                            vertical: 5, horizontal: 20),
                        child: Text(MyString.backButton,
                            style: MyTextStyle.liveStreamTextButton.copyWith(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xff333333))),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
