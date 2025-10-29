import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/formfield/my.custom.form.field.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/validator/validator.dart';

import '../../../constants/textstyle/text.style.asset.dart';
import '../../cubit/seen.unseen.text.form.cubit.dart';
import 'forgot.password.change.pass.cubit.dart';

class ForgotPasswordChangePassForm extends StatelessWidget {
  const ForgotPasswordChangePassForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          BlocProvider(
            create: (context) => SeenUnseeenCubit(),
            child: BlocBuilder<SeenUnseeenCubit, bool>(
              builder: (context, isSeenPass) {
                return MyCustomFormFieldWithTitle(
                  hintText: MyString.hintTextPass,
                  validator: Validator.passValidate,
                  title: 'パスワード',
                  titleStyle: MyTextStyle.title1.copyWith(
                      color: const Color(0xffbbbbbb),
                      fontSize: 11,
                      fontWeight: FontWeight.w700),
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
                  editingController: context
                      .read<ForgotPasswordChangePassCubit>()
                      .passwordController,
                );
              },
            ),
          ),
          const SizedBox(
            height: 15,
          ),
          BlocProvider(
            create: (context) => SeenUnseeenCubit(),
            child: BlocBuilder<SeenUnseeenCubit, bool>(
              builder: (context, isSeenPass) {
                return MyCustomFormFieldWithTitle(
                  hintText: MyString.hintTextPass,
                  validator: context
                      .read<ForgotPasswordChangePassCubit>()
                      .validatorConfirmPass,
                  title: 'パスワード確認',
                  titleStyle: MyTextStyle.title1.copyWith(
                      color: const Color(0xffbbbbbb),
                      fontSize: 11,
                      fontWeight: FontWeight.w700),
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
                  editingController: context
                      .read<ForgotPasswordChangePassCubit>()
                      .confirmPasswordController,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
