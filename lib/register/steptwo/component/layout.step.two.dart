// ignore_for_file: prefer_typing_uninitialized_variables

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/boxshadown/box.shadown.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/constants/choose.date.dart';
import 'package:ivy_influencer/constants/choose.image.on.click.dart';
import 'package:ivy_influencer/constants/formfield/my.custom.form.field.dart';
import 'package:ivy_influencer/constants/gradient/my.gradient.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/register/component/step.component.dart';
import 'package:ivy_influencer/register/register.cubit.dart';
import 'package:ivy_influencer/register/steptwo/component/radio.select.dart';
import 'package:ivy_influencer/register/steptwo/steptwo.cubit.dart';
import 'package:models/models.dart';
import 'package:photo_manager_image_provider/photo_manager_image_provider.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';

class LayoutRegisterStepTwo extends StatelessWidget {
  final SteptwoCubit cubit;
  final Gender selectGender;
  final String date;
  final Function() onTapAccess;
  final Function() onTapBack;
  final bool? showComponent;
  const LayoutRegisterStepTwo(
      {super.key,
      required this.cubit,
      required this.selectGender,
      required this.date,
      required this.onTapAccess,
      required this.onTapBack,
      this.showComponent});

  @override
  Widget build(BuildContext context) {
    const option = ThumbnailOption(size: ThumbnailSize.square(200));
    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage(MyImageAsset.backgroundRegister),
              fit: BoxFit.cover)),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.1,
              ),
              Text(
                MyString.titleRegisterStepTwo,
                style: MyTextStyle.heading3.copyWith(color: Colors.white),
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.03,
              ),
              (showComponent == true)
                  ? const StepComponent()
                  : const SizedBox(height: 10),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.03,
              ),
              SizedBox(
                width: 140,
                height: 140,
                child: ChooseImageOnClick(
                  cacheRegisterModel: context
                      .read<RegisterCubit>()
                      .dataCacheRegister
                      ?.copyWith(
                          avatar: cubit.state.avatarUrl,
                          name: cubit.state.name,
                          readName: cubit.state.nameRead,
                          gender: cubit.state.gender,
                          birthDay: cubit.state.date),
                  gender: selectGender,
                  callBack: (asset) {
                    cubit.updateAvarFile(asset);
                  },
                  currentImage: cubit.state.avatarFile,
                  child: cubit.state.typeFileAvatar == TypeFileAvatar.initial
                      ? Image.asset(
                          MyImageAsset.avarDefault,
                          width: 140,
                          height: 140,
                        )
                      : cubit.state.typeFileAvatar == TypeFileAvatar.file
                          ? Center(
                              child: ClipOval(
                                child: AssetEntityImage(
                                  cubit.state.avatarFile!,
                                  isOriginal: false,
                                  width: 140,
                                  height: 140,
                                  thumbnailSize: option.size,
                                  thumbnailFormat: option.format,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            )
                          : ClipOval(
                              child: SizedBox(
                                  width: 150,
                                  height: 150,
                                  child: Image.network(
                                    cubit.state.avatarUrl ?? "",
                                    fit: BoxFit.cover,
                                  )),
                            ),
                ),
              ),
              Form(
                key: cubit.keyFrom,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MyCustomFormFieldWithTitle(
                        editingController: cubit.nameController,
                        validator: cubit.validateName,
                        widgetTitle: Text.rich(TextSpan(
                            text: MyString.nameFielTitle,
                            style: MyTextStyle.title1
                                .copyWith(color: Colors.white, fontSize: 11),
                            children: [
                              TextSpan(
                                  text: MyString.requried,
                                  style: MyTextStyle.body1.copyWith(
                                      color: Colors.red,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700))
                            ])),
                        title: '',
                        titleStyle: MyTextStyle.title1.copyWith(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w700),
                        hintText: "Aa",
                        hintStyle: MyTextStyle.title1.copyWith(
                            color: const Color(0xffbbbbbb),
                            fontSize: 16,
                            fontWeight: FontWeight.w500),
                        keyboardType: TextInputType.text,
                        onChanged: (value) {
                          cubit.updateName(value);
                        },
                      ),
                      const SizedBox(height: 10),
                      MyCustomFormFieldWithTitle(
                        editingController: cubit.nameReadController,
                        validator: cubit.validateNameRead,
                        widgetTitle: Text.rich(TextSpan(
                          text: MyString.nameReadFielTitle,
                          style: MyTextStyle.title1
                              .copyWith(color: Colors.white, fontSize: 11),
                        )),
                        title: '',
                        titleStyle: MyTextStyle.title1.copyWith(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w700),
                        hintText: "カタカナで入力してください",
                        hintStyle: MyTextStyle.title1.copyWith(
                            color: const Color(0xffbbbbbb),
                            fontSize: 16,
                            fontWeight: FontWeight.w500),
                        keyboardType: TextInputType.text,
                        // inputFormatters: [KatakanaInputFormatter()],
                        onChanged: (value) {
                          cubit.updateNameRead(value);
                        },
                      ),
                      const SizedBox(height: 10),
                      Text(
                        MyString.genderTitle,
                        style: MyTextStyle.title1
                            .copyWith(color: Colors.white, fontSize: 11),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: RadioSelect(
                              title: Gender.male.text,
                              onTap: () {
                                cubit.updateGender(Gender.male);
                                cubit.setDataDefault();
                              },
                              isSelected: selectGender == Gender.male,
                            ),
                          ),
                          Expanded(
                            child: RadioSelect(
                              title: Gender.female.text,
                              onTap: () {
                                cubit.updateGender(Gender.female);
                                cubit.setDataDefault();
                              },
                              isSelected: selectGender == Gender.female,
                            ),
                          )
                        ],
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Text.rich(TextSpan(
                          text: MyString.dateTitle,
                          style: MyTextStyle.title1
                              .copyWith(color: Colors.white, fontSize: 11),
                          children: [
                            TextSpan(
                                text: MyString.requried,
                                style: MyTextStyle.body1.copyWith(
                                    color: Colors.red,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700))
                          ])),
                      const SizedBox(
                        height: 5,
                      ),
                      ChooseDate(
                        height: 45,
                        date: date,
                        hintText: MyString.hintDate,
                        hintStyle: MyTextStyle.body1.copyWith(
                            fontSize: 16,
                            color: const Color(0xffbbbbbb),
                            fontWeight: FontWeight.w500),
                        onChooseDate: (String date) {
                          cubit.updateDate(date);
                        },
                        isNull: cubit.state.checkDate == CheckDate.no,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30),
              ButtonNotClickMulti(
                onTap: onTapAccess,
                child: Container(
                  decoration: BoxDecoration(
                      gradient: MyGradient.gradientMain,
                      borderRadius: BorderRadius.circular(10)),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  alignment: Alignment.center,
                  margin:
                      const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                  child: const Text(
                    MyString.acceptStepTwoButton,
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              ButtonNotClickMulti(
                onTap: onTapBack,
                child: Container(
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [MyBoxShadow.shadowButton]),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  alignment: Alignment.center,
                  margin:
                      const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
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
    );
  }
}

enum TypeFileAvatar { initial, url, file }

enum CheckDate { yes, no }
