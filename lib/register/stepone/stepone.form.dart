import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/formfield/my.custom.form.field.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/register/stepone/stepone.cubit.dart';

import '../../main/cubit/seen.unseen.text.form.cubit.dart';

class StepOneForm extends StatelessWidget {
  const StepOneForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          MyCustomFormFieldWithTitle(
              validator: context.read<SteponeCubit>().validateEmail,
              title: 'メールアドレス',
              titleStyle: MyTextStyle.title1.copyWith(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w700),
              hintStyle: MyTextStyle.title1.copyWith(
                  color: const Color(0xffbbbbbb),
                  fontSize: 16,
                  fontWeight: FontWeight.w500),
              prefixWidget: Image.asset(MyImageAsset.emailIcon),
              editingController: context.read<SteponeCubit>().emailController,
              hintText: "v-girl@ai.com"),
          const SizedBox(
            height: 10,
          ),
          BlocProvider(
            create: (context) => SeenUnseeenCubit(),
            child: BlocBuilder<SeenUnseeenCubit, bool>(
              builder: (context, isSeenPass) {
                return MyCustomFormFieldWithTitle(
                  validator: context.read<SteponeCubit>().validatorPass,
                  title: 'パスワード',
                  titleStyle: MyTextStyle.title1.copyWith(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w700),
                  hintText: MyString.hintextRegister,
                  hintStyle: MyTextStyle.title1.copyWith(
                      color: const Color(0xffbbbbbb),
                      fontSize: 16,
                      fontWeight: FontWeight.w500),
                  isPass: !isSeenPass,
                  prefixWidget: Image.asset(MyImageAsset.keyIcon),
                  suffixWidget: GestureDetector(
                    onTap: () {
                      context.read<SeenUnseeenCubit>().changeSeen();
                    },
                    behavior: HitTestBehavior.translucent,
                    child: Icon(
                      !isSeenPass ? Icons.visibility_off : Icons.visibility,
                      size: 20,
                      color: Colors.grey,
                    ),
                  ),
                  editingController:
                      context.read<SteponeCubit>().passwordController,
                );
              },
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          BlocProvider(
            create: (context) => SeenUnseeenCubit(),
            child: BlocBuilder<SeenUnseeenCubit, bool>(
              builder: (context, isSeenPass) {
                return MyCustomFormFieldWithTitle(
                  validator: context.read<SteponeCubit>().validatorConfirmPass,
                  title: 'パスワード確認',
                  titleStyle: MyTextStyle.title1.copyWith(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w700),
                  hintText: MyString.hintextRegister,
                  hintStyle: MyTextStyle.title1.copyWith(
                      color: const Color(0xffbbbbbb),
                      fontSize: 16,
                      fontWeight: FontWeight.w500),
                  isPass: !isSeenPass,
                  prefixWidget: Image.asset(MyImageAsset.keyIcon),
                  suffixWidget: GestureDetector(
                    onTap: () {
                      context.read<SeenUnseeenCubit>().changeSeen();
                    },
                    behavior: HitTestBehavior.translucent,
                    child: Icon(
                      !isSeenPass ? Icons.visibility_off : Icons.visibility,
                      size: 20,
                      color: Colors.grey,
                    ),
                  ),
                  editingController:
                      context.read<SteponeCubit>().confirmPasswordController,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  checkForm() {}
}
