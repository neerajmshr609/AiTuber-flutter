import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/main/changemail/change.mail.cubit.dart';

import '../../constants/formfield/my.custom.form.field.dart';
import '../../constants/validator/validator.dart';

class ChangeMailForm extends StatelessWidget {
  const ChangeMailForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          MyCustomFormFieldWithTitle(
              validator: Validator.emailValidate,
              title: "メールアドレス",
              titleStyle: MyTextStyle.title1.copyWith(
                color: const Color(0xFFBBBBBB), fontSize: 11, fontWeight: FontWeight.w700),
              hintStyle: MyTextStyle.title1.copyWith(
                  color: const Color(0xffbbbbbb),
                  fontSize: 16,
                  fontWeight: FontWeight.w500),
              prefixWidget: Image.asset(MyImageAsset.emailIcon),
              editingController:
                  context.read<ChangeMailCubit>().emailController,
              hintText: "v-girl@ai.com"),
        ],
      ),
    );
  }
}
