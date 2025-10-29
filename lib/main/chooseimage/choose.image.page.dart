// ignore_for_file: prefer_const_constructors
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/button.dropdown.dart';
import 'package:ivy_influencer/constants/gradient/my.gradient.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/main/chooseimage/checkpermission/check.permission.cubit.dart';
import 'package:ivy_influencer/main/chooseimage/choose.image.cubit.dart';
import 'package:ivy_influencer/main/chooseimage/choose.image.cubit.state.dart';
import 'package:ivy_influencer/main/chooseimage/choose.image.tab.dart';
import 'package:ivy_influencer/main/chooseimage/default/default.image.page.dart';
import 'package:ivy_influencer/main/chooseimage/loadcategory/choose.image.bloc.dart';
import 'package:ivy_influencer/main/chooseimage/loadcategory/choose.image.local.dart';
import 'package:ivy_influencer/main/chooseimage/loadcategory/load.category.cubit.dart';
import 'package:ivy_influencer/my.life.cycle.dart';
import 'package:models/models.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';
import '../../../constants/color/color.asset.dart';
import '../../../constants/strings/string.content.dart';
import '../../../constants/textstyle/text.style.asset.dart';

class ChooseImagePage extends StatefulWidget {
  final CacheRegisterModel? cacheRegisterModel;
  const ChooseImagePage({super.key, this.cacheRegisterModel});

  @override
  State<ChooseImagePage> createState() => _ChooseImagePageState();
}

class _ChooseImagePageState extends State<ChooseImagePage>
    with TickerProviderStateMixin {
  LifecycleEventHandler? eventHandle;
  late TabController controller;
  @override
  void initState() {
    super.initState();
    eventHandle = LifecycleEventHandler(
        resumeCallBack: () async => setState(() {
              _requestPermissionAgain();
            }));
    WidgetsBinding.instance.addObserver(eventHandle!);
    controller = TabController(
      initialIndex: 0,
      length: TabChooseImage.values.length,
      vsync: this,
    );
    if (widget.cacheRegisterModel != null &&
        widget.cacheRegisterModel?.reOpen == true) {
      jumChonseImage();
    }
  }

  jumChonseImage() async {
    Future.delayed(Duration(milliseconds: 500))
        .then((value) => controller.animateTo(1));
  }

  @override
  void dispose() {
    controller.dispose();
    if (eventHandle != null) {
      WidgetsBinding.instance.removeObserver(eventHandle!);
    }
    super.dispose();
  }

  void _requestPermissionAgain() {
    if (mounted) {
      context.read<CheckPermissionImageCubit>().checkPermission();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ChooseImageCubit, ChooseImageCubitState>(
      listener: (context, state) {
        controller.animateTo(state.tabChooseImage?.index ?? 0);
      },
      builder: (context, state) {
        return Scaffold(
            backgroundColor: Colors.white,
            bottomNavigationBar: Container(
              height: 34,
              color: Colors.white,
            ),
            body: DefaultTabController(
              initialIndex: controller.index,
              length: 2,
              child: Container(
                color: Colors.white,
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.only(left: 5, right: 5),
                      decoration: const BoxDecoration(
                          color: Colors.white,
                          border: Border(
                              bottom: BorderSide(
                                  width: 1, color: Color(0xffb9aebc)))),
                      child: Stack(
                        alignment: AlignmentDirectional.bottomCenter,
                        children: [
                          TabBar(
                              onTap: (value) {
                                context
                                    .read<ChooseImageCubit>()
                                    .changeOption(TabChooseImage.values[value]);
                              },
                              labelColor: Colors.black,
                              labelStyle: MyTextStyle.title1.copyWith(
                                  fontSize: 12,
                                  color: MyColor.colorText,
                                  fontWeight: FontWeight.w500),
                              unselectedLabelStyle: MyTextStyle.title1.copyWith(
                                  fontSize: 12,
                                  color: MyColor.colorText,
                                  fontWeight: FontWeight.w500),
                              labelPadding: EdgeInsets.zero,
                              indicatorWeight: 0.1,
                              indicatorColor: Color.fromARGB(0, 146, 144, 237),
                              // indicatorWeight: 4,s
                              tabs: TabChooseImage.values
                                  .map((tab) => Tab(icon: Text(tab.text)))
                                  .toList()),
                          Row(
                            children: [
                              for (var itemGiftType in TabChooseImage.values)
                                Expanded(
                                  child:
                                      (itemGiftType.index == controller.index)
                                          ? Container(
                                              height: 3,
                                              decoration: BoxDecoration(
                                                  gradient:
                                                      MyGradient.gradientMain),
                                            )
                                          : Container(),
                                ),
                            ],
                          )
                        ],
                      ),
                    ),
                    Expanded(
                      child: TabBarView(
                        controller: controller,
                        physics: const NeverScrollableScrollPhysics(),
                        children: [
                          DefaultImagePage(),
                          ChooseImageLocalPage(
                            cacheRegisterModel: widget.cacheRegisterModel,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            appBar: AppBar(
              leading: GestureDetector(
                onTap: () {
                  context.pop();
                },
                child: const Padding(
                  padding: EdgeInsets.only(left: 16.0),
                  child: Icon(Icons.arrow_back_ios_outlined),
                ),
              ),
              actions: [
                (state.tabChooseImage == TabChooseImage.local)
                    ? BlocBuilder<LoadCategoryCubit, List<AssetPathEntity>>(
                        builder: (context, state) {
                          if (state.isEmpty) {
                            return const SizedBox.shrink();
                          }
                          return Padding(
                            padding: const EdgeInsets.only(
                                right: 16.0, top: 8, bottom: 8),
                            child: SizedBox(
                              width: 100,
                              height: 50,
                              child: ButtonDropdown<AssetPathEntity>(
                                selectedItem: state.first,
                                childs: state
                                    .map((e) =>
                                        DropdownMenuItem<AssetPathEntity>(
                                            value: e,
                                            child: e.isAll
                                                ? Text(
                                                    MyString.allImage,
                                                    style: MyTextStyle.body1,
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  )
                                                : Text(
                                                    e.name,
                                                    style: MyTextStyle.body1,
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  )))
                                    .toList(),
                                items: state,
                                callback: (value) {
                                  context
                                      .read<ChooseImageBloc>()
                                      .getImage(value);
                                },
                              ),
                            ),
                          );
                        },
                      )
                    : SizedBox(
                        width: 116,
                      )
              ],
              backgroundColor: Colors.white,
              iconTheme: const IconThemeData(color: MyColor.neutralPrimaryText),
              centerTitle: false,
              leadingWidth: 42,
              shadowColor: Colors.black.withOpacity(0.3),
              elevation: 1,
              titleSpacing: 4,
              title: Center(
                child: Text(StringContent.addPictureTitle,
                    style: MyTextStyle.heading4),
              ),
            ));
      },
    );
  }
}
