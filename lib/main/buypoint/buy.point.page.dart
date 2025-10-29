// ignore_for_file: use_build_context_synchronously, deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/bottonback.dart';
import 'package:ivy_influencer/constants/component/error.widget.dart';
import 'package:ivy_influencer/constants/component/error/error.cubit.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/main/drawer/drawer.page.dart';
import 'package:ivy_influencer/main/main.cubit.dart';
import 'package:models/models.dart';
import 'package:repository_authentication/authentication.repository.dart';

import '../../constants/assets/image.asset.dart';
import '../../constants/strings/string.asset.dart';
import 'buy.point.cubit.dart';
import 'buy.point.cubit.state.dart';
import 'buypointoption/buy.point.option.component.dart';

class BuyPointPage extends StatelessWidget {
  const BuyPointPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BuyPointCubit, BuyPointCubitState>(
      listener: (BuildContext context, BuyPointCubitState state) async {
        if (state.status == BuyPointStatus.successGift) {
          if (state.statusPoint == CheckPointStatus.notenough) {
            context.pop(false);
          }
          if (state.statusPoint == CheckPointStatus.enough) {
            context.pop(false);
          }
        }
        if (state.status == BuyPointStatus.successWithOutGift) {}
        if (state.status == BuyPointStatus.error) {
          context.read<ErrorCubit>().showDialog(widgetShow: ErrorWidgetApp(errorModel: ErrorModel()));
        }
      },
      builder: (context, state) {
        return Stack(
          children: [
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(image: DecorationImage(fit: BoxFit.cover, image: AssetImage(MyImageAsset.backgroundRegister))),
                child: Scaffold(
                  key: context.read<MainCubit>().keyByPoint,
                  endDrawerEnableOpenDragGesture: false,
                  endDrawer: const DrawerPage(),
                  backgroundColor: Colors.transparent,
                  appBar: AppBar(
                    toolbarHeight: 40,
                    shadowColor: Colors.transparent,
                    backgroundColor: Colors.transparent,
                    leading: const BuottonBackComponent(),
                    leadingWidth: 50,
                    title: Text(
                      MyString.buyPointTitle,
                      style: MyTextStyle.body1.copyWith(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white),
                    ),
                    centerTitle: true,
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
                    color: Colors.white,
                    width: double.infinity,
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        decoration: const BoxDecoration(
                          color: Color(0xFFf3f5f5),
                        ),
                        child: Column(
                          children: [
                            Text(
                              MyString.myPointHave,
                              style: MyTextStyle.title1.copyWith(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black),
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  MyImageAsset.iconCoin,
                                  width: 40,
                                  height: 40,
                                  fit: BoxFit.cover,
                                ),
                                const SizedBox(
                                  width: 10,
                                ),
                                Text((context.read<AuthenticationRepository>().currentUser?.totalPoint() ?? 0).toString(),
                                    style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold))
                              ],
                            ),
                          ],
                        ),
                      ),
                      const Expanded(child: BuyPointOption()),
                    ]),
                  ),
                ),
              ),
            ),
            Positioned.fill(
                child: state.status == BuyPointStatus.loading
                    ? WillPopScope(
                        onWillPop: () async => false,
                        child: Container(
                            decoration: BoxDecoration(color: Colors.black.withOpacity(0.4)),
                            child: const Center(child: CircularProgressIndicator())),
                      )
                    : const SizedBox.shrink())
          ],
        );
      },
    );
  }
}
