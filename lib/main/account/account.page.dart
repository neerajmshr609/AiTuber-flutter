// ignore_for_file: use_build_context_synchronously

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/bottonback.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/constants/choose.image.on.click.dart';
import 'package:ivy_influencer/constants/component/error.widget.dart';
import 'package:ivy_influencer/constants/component/error/error.cubit.dart';
import 'package:ivy_influencer/constants/component/loading/loading.cubit.dart';
import 'package:ivy_influencer/constants/formfield/my.custom.form.field.dart';
import 'package:ivy_influencer/main/account/component/noti.update.success.dart';
import 'package:ivy_influencer/main/drawer/drawer.page.dart';
import 'package:ivy_influencer/main/main.cubit.dart';
import 'package:models/models.dart';
import 'package:photo_manager_image_provider/photo_manager_image_provider.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';
import 'package:photo_manager_image_provider/photo_manager_image_provider.dart';
import '../../constants/assets/image.asset.dart';
import '../../constants/strings/string.asset.dart';
import '../../constants/textstyle/text.style.asset.dart';
import 'account.cubit.dart';
import 'account.cubit.state.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AccountCubit, AccountCubitState>(
      listener: (context, state) {
        if (state.accountStatus == AccountStatus.loading) {
          context.read<LoadingCubit>().makeLoading();
        } else {
          context.read<LoadingCubit>().makeNoneLoading();
        }
        if (state.accountStatus == AccountStatus.success) {
          context
              .read<ErrorCubit>()
              .showDialog(widgetShow: const NotiUpdateSuccess());
        }
        if (state.accountStatus == AccountStatus.error) {
          context
              .read<ErrorCubit>()
              .showDialog(widgetShow: ErrorWidgetApp(errorModel: ErrorModel()));
        }
      },
      builder: (context, state) {
        const option = ThumbnailOption(size: ThumbnailSize.square(200));
        return ButtonNotClickMulti(
          onTap: () {
            FocusScope.of(context).requestFocus(FocusNode());
          },
          child: Scaffold(
            key: context.read<MainCubit>().keyAccount,
            endDrawerEnableOpenDragGesture: false,
            endDrawer: const DrawerPage(),
            backgroundColor: Colors.white,
            appBar: AppBar(
              toolbarHeight: 40,
              shadowColor: Colors.transparent,
              backgroundColor: const Color.fromARGB(255, 0, 0, 0),
              flexibleSpace: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: <Color>[Color(0xff9190ed), Color(0xfff8c3d3)]),
                ),
              ),
              leading: const BuottonBackComponent(),
              centerTitle: true,
              title: Text(
                MyString.accountTitle,
                style: MyTextStyle.body1.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Colors.white),
              ),
              actions: [
                InkWell(
                  onTap: () {
                    context.read<MainCubit>().openEndDrawer();
                  },
                  child: Image.asset(
                    MyImageAsset.iconSettings,
                    width: 24,
                    height: 24,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(
                  width: 20,
                )
              ],
            ),
            body: Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              decoration: const BoxDecoration(color: Colors.white),
              padding: const EdgeInsets.only(left: 20, right: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          const SizedBox(height: 20),
                          state.typeFileAvatar == TypeFileAvatar.initial
                              ? ClipOval(
                                  child: CachedNetworkImage(
                                    imageUrl: context
                                            .read<AccountCubit>()
                                            .userModel
                                            .avatarPath ??
                                        "",
                                    placeholder: (context, url) => const Center(
                                        child: CircularProgressIndicator()),
                                    errorWidget: (context, url, error) =>
                                        Image.asset(
                                      width: 150,
                                      height: 150,
                                      MyImageAsset.avarDefault,
                                      fit: BoxFit.cover,
                                    ),
                                    width: 150,
                                    height: 150,
                                    fit: BoxFit.cover,
                                  ),
                                )
                              : state.typeFileAvatar == TypeFileAvatar.file
                                  ? ClipOval(
                                      child: SizedBox(
                                        width: 150,
                                        height: 150,
                                        child: AssetEntityImage(
                                          state.avatarFile!,
                                          isOriginal: false,
                                          width: 150,
                                          height: 150,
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
                                            state.avatarUrl ?? "",
                                            fit: BoxFit.cover,
                                          )),
                                    ),
                          const SizedBox(height: 10),
                          ChooseImageOnClick(
                            gender:
                                context.read<AccountCubit>().userModel.gender ??
                                    Gender.male,
                            callBack: (asset) {
                              context
                                  .read<AccountCubit>()
                                  .updateAvarFile(asset);
                            },
                            currentImage: state.avatarFile,
                            child: Container(
                              width: 80,
                              padding: const EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                  border:
                                      Border.all(width: 1, color: Colors.black),
                                  borderRadius: BorderRadius.circular(40)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                      height: 12,
                                      child: Image.asset(
                                        MyImageAsset.iconCamera,
                                        fit: BoxFit.cover,
                                      )),
                                  const SizedBox(width: 5),
                                  Text(
                                    MyString.photoCamera,
                                    style: MyTextStyle.body1.copyWith(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Form(
                              key: context.read<AccountCubit>().keyFrom,
                              child: Column(
                                children: [
                                  MyCustomFormFieldWithTitle(
                                    widgetTitle: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          MyString.nameFielTitle,
                                          style: MyTextStyle.body1.copyWith(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                              color: const Color(0xFF333333)),
                                        ),
                                        Text(
                                          "${state.name.length}/20",
                                          style: MyTextStyle.body1.copyWith(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                              color: const Color(0xFF000000)),
                                        )
                                      ],
                                    ),
                                    editingController: context
                                        .read<AccountCubit>()
                                        .nameController,
                                    validator:
                                        context.read<AccountCubit>().validate,
                                    title: MyString.nameFielTitle,
                                    hintText: "",
                                    onChanged: (value) {
                                      context
                                          .read<AccountCubit>()
                                          .updateName(value);
                                    },
                                    keyboardType: TextInputType.text,
                                    maxLength: 20,
                                    helperStyle: const TextStyle(fontSize: 0),
                                  ),
                                  MyCustomFormFieldWithTitle(
                                    widgetTitle: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          MyString.nameReadFielTitle,
                                          style: MyTextStyle.body1.copyWith(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                              color: const Color(0xFF333333)),
                                        ),
                                        Text(
                                          "${state.readConvention.length}/20",
                                          style: MyTextStyle.body1.copyWith(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                              color: const Color(0xFF000000)),
                                        )
                                      ],
                                    ),
                                    editingController: context
                                        .read<AccountCubit>()
                                        .nameReadController,
                                    validator: context
                                        .read<AccountCubit>()
                                        .validateReadName,
                                    title: MyString.nameFielTitle,
                                    hintText: "",
                                    onChanged: (value) {
                                      context
                                          .read<AccountCubit>()
                                          .updateNameRead(value);
                                    },
                                    keyboardType: TextInputType.text,
                                    maxLength: 20,
                                    helperStyle: const TextStyle(fontSize: 0),
                                  ),
                                ],
                              )),
                          const SizedBox(height: 30),
                          const Divider(height: 1, color: Color(0xFFDDDDDD)),
                          ItemInfor(
                            title: MyString.genderTitle,
                            content: context
                                    .read<AccountCubit>()
                                    .userModel
                                    .gender
                                    ?.text ??
                                "",
                          ),
                          const Divider(height: 1, color: Color(0xFFDDDDDD)),
                          ItemInfor(
                            title: MyString.dateTitleAccount,
                            content: context
                                    .read<AccountCubit>()
                                    .userModel
                                    .birthday ??
                                "",
                          ),
                          const Divider(height: 1, color: Color(0xFFDDDDDD)),
                          ItemInforPoint(
                            title: MyString.bonusPointTitle,
                            point: state.totalPointModel.bonusPoint ?? 0,
                            note: MyString.noteBonusPointTitle,
                          ),
                          const Divider(height: 1, color: Color(0xFFDDDDDD)),
                          ItemInforPoint(
                            title: MyString.paymentPointTitle,
                            point: state.totalPointModel.paymentPoint ?? 0,
                          ),
                          const Divider(height: 1, color: Color(0xFFDDDDDD)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            bottomNavigationBar: Container(
              margin: EdgeInsets.only(
                  bottom: 30,
                  left: MediaQuery.of(context).size.width * 0.1,
                  right: MediaQuery.of(context).size.width * 0.1),
              height: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xffa139ef),
                    Color(0xffdb73b9)
                  ], // Mảng màu để tạo dốc
                ),
              ),
              child: InkWell(
                onTap: () {
                  FocusScope.of(context).requestFocus(FocusNode());
                  var isFormTrue = context.read<AccountCubit>().checkForm();
                  if (isFormTrue) {
                    context.read<AccountCubit>().updateProfile();
                  }
                },
                child: Center(
                  child: Text(
                    MyString.btnChangeProfileTitle,
                    style: MyTextStyle.title1.copyWith(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class ItemInfor extends StatelessWidget {
  final String title;
  final String content;
  const ItemInfor({super.key, required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 15, bottom: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: MyTextStyle.title1.copyWith(
                fontSize: 12,
                color: const Color(0xFF888888),
                fontWeight: FontWeight.w500),
          ),
          Text(
            content,
            style: MyTextStyle.title1.copyWith(
                fontSize: 16,
                color: const Color(0xFF888888),
                fontWeight: FontWeight.w500),
          )
        ],
      ),
    );
  }
}

class ItemInforPoint extends StatelessWidget {
  final String title;
  final int point;
  final String? note;
  const ItemInforPoint(
      {super.key, required this.title, required this.point, this.note});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 15, bottom: (note != null) ? 5 : 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      title,
                      style: MyTextStyle.title1.copyWith(
                          fontSize: 12,
                          color: const Color(0xFF888888),
                          fontWeight: FontWeight.w500),
                    ),
                    SizedBox(
                        width: 20,
                        child: Image.asset(
                          MyImageAsset.iconCoin,
                          fit: BoxFit.fitWidth,
                        ))
                  ],
                ),
                (note != null)
                    ? Text(
                        note!,
                        style: MyTextStyle.body1.copyWith(
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFFFF5A79)),
                      )
                    : const SizedBox.shrink()
              ],
            ),
          ),
          Column(
            children: [
              Text(
                point.toString(),
                style: MyTextStyle.title1.copyWith(
                    fontSize: 16,
                    color: const Color(0xFF000000),
                    fontWeight: FontWeight.w500),
              ),
              SizedBox(
                height: (note != null) ? 10 : 0,
              )
            ],
          )
        ],
      ),
    );
  }
}
