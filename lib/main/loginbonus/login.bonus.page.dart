// ignore_for_file: use_build_context_synchronously, prefer_const_constructors, unused_local_variable

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/constants/gradient/gradient.text.dart';
import 'package:ivy_influencer/constants/gradient/my.gradient.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/main.router.constant.dart';
import 'package:ivy_influencer/main/loginbonus/dialog/dialog.show.bonus.info.dart';
import 'package:repository_authentication/authentication.repository.dart';
import 'package:repository_login_bonus/login.bonus.repository.dart';
import 'component/itembonus.dart';
import 'login.bonus.cubit.dart';
import 'login.bonus.cubit.state.dart';

class LoginBonusPage extends StatefulWidget {
  const LoginBonusPage({super.key});

  @override
  State<LoginBonusPage> createState() => _LoginBonusPageState();
}

class _LoginBonusPageState extends State<LoginBonusPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      var token = await MySharedPreferences.getToken();
      context.read<AuthenticationRepository>().getUserMoodel(token: token);
    });
  }

  @override
  Widget build(BuildContext context) {
    double widthScreen = MediaQuery.of(context).size.width;
    double heightScreen = MediaQuery.of(context).size.height;
    double widthContainer = 0;
    double heightContainer = 0;
    if (widthScreen < heightScreen) {
      if (widthScreen > 365) {
        widthContainer = 335;
        heightContainer = 420;
      } else {
        widthContainer = widthScreen - 30;
        heightContainer = widthContainer / 0.8;
      }
    } else {
      if (heightScreen > 450) {
        widthContainer = 335;
        heightContainer = 420;
      } else {
        heightContainer = heightScreen - 30;
        widthContainer = heightContainer * 0.8;
      }
    }
    var bonus = context.read<LoginBonusRepository>().bonus;
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Container(
        decoration: BoxDecoration(
            image: DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage(MyImageAsset.backgroundRegister))),
        child: BlocBuilder<LoginBonusCubit, LoginBonusCubitState>(
          builder: (context, state) {
            return Scaffold(
              backgroundColor: Colors.transparent,
              body: SizedBox(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Center(
                        child: Container(
                          margin: const EdgeInsets.only(left: 15, right: 15),
                          width: widthContainer,
                          height: heightContainer,
                          decoration: BoxDecoration(
                              image: DecorationImage(
                            image: AssetImage(
                                MyImageAsset.backgroundOptionLoginbonus),
                            fit: BoxFit.fill,
                          )),
                          child: Center(
                            child: Column(
                              children: [
                                SizedBox(height: heightContainer * 0.15),
                                (bonus?.dayOfNumber == 1)
                                    ? GradientText(MyString.titleLgonbonustop,
                                        gradient: const LinearGradient(colors: [
                                          Color(0xFFF2709C),
                                          Color(0xFFFF9472),
                                        ], stops: [
                                          0.5,
                                          1
                                        ], transform: GradientRotation(120)),
                                        style: MyTextStyle.title1.copyWith(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 21))
                                    : Text(
                                        MyString.titleLgonbonustop,
                                        style: MyTextStyle.title1.copyWith(
                                            color: Colors.white,
                                            fontSize: 21,
                                            fontWeight: FontWeight.w700,
                                            shadows: [
                                              Shadow(
                                                  color: Color(0xFFDC0000),
                                                  offset: const Offset(0, 0),
                                                  blurRadius: 5)
                                            ]),
                                      ),
                                (bonus?.dayOfNumber == 1)
                                    ? GradientText(MyString.titleLgonbonusdown,
                                        gradient: const LinearGradient(colors: [
                                          Color(0xFFF2709C),
                                          Color(0xFFFF9472),
                                        ], stops: [
                                          0.5,
                                          1
                                        ], transform: GradientRotation(120)),
                                        style: MyTextStyle.title1.copyWith(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 16))
                                    : Text(
                                        MyString.titleLgonbonusdown,
                                        style: MyTextStyle.title1.copyWith(
                                            color: Colors.white,
                                            fontSize: 16,
                                            fontWeight: FontWeight.w700,
                                            shadows: [
                                              Shadow(
                                                  color: Color(0xFFDC0000),
                                                  offset: const Offset(0, 0),
                                                  blurRadius: 5)
                                            ]),
                                      ),
                                SizedBox(
                                  width: widthContainer,
                                  height: heightContainer * 0.57,
                                  child: GridView.builder(
                                    padding: const EdgeInsets.all(20),
                                    gridDelegate:
                                        const SliverGridDelegateWithFixedCrossAxisCount(
                                            childAspectRatio: 8 / 10,
                                            crossAxisCount: 4,
                                            mainAxisSpacing: 20,
                                            crossAxisSpacing: 15),
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemCount: state.listBonusModel.length,
                                    itemBuilder: (context, index) {
                                      var bonusModel =
                                          state.listBonusModel[index];
                                      return ComponentItemBonus(
                                        bonusModel: bonusModel,
                                        isDayBonus: bonus?.dayOfNumber ==
                                            bonusModel.dayOfNumber,
                                        isReceived: (bonus?.dayOfNumber !=
                                                null &&
                                            bonusModel.dayOfNumber != null &&
                                            bonusModel.dayOfNumber! <
                                                bonus!.dayOfNumber!),
                                      );
                                    },
                                  ),
                                ),
                                Center(
                                  child: ButtonNotClickMulti(
                                      onTap: () async {
                                        await showDialog(
                                          context: context,
                                          barrierDismissible: false,
                                          builder: (context) =>
                                              const DialogShowBonusInfo(),
                                        );
                                        context.pop();
                                        context.push(MainRouterPath.routerMain);
                                      },
                                      child: Container(
                                        width: 140,
                                        height: heightContainer * 0.1,
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                            gradient: MyGradient.gradientMain,
                                            borderRadius:
                                                BorderRadius.circular(20)),
                                        child: FittedBox(
                                          child: const Text('受け取る',
                                              style: TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 16)),
                                        ),
                                      )),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width,
                        height: MediaQuery.of(context).size.height,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                SizedBox(
                                  height:
                                      MediaQuery.of(context).size.height * 0.35,
                                  child: Image.asset(
                                    MyImageAsset.imageYuiSaionji,
                                    fit: BoxFit.fitHeight,
                                  ),
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width,
                        height: MediaQuery.of(context).size.height,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              height: heightContainer + 80,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Container(
                                  margin: EdgeInsets.only(right: 10),
                                  padding: EdgeInsets.only(
                                      top: 6, bottom: 6, left: 15, right: 15),
                                  height: 60,
                                  decoration: BoxDecoration(
                                      gradient: MyGradient.gradientMain,
                                      borderRadius: BorderRadius.circular(12)),
                                  child: Center(
                                    child: Text(
                                      maxLines: 2,
                                      MyString.noteIdolBonusLogin,
                                      style: MyTextStyle.body1.copyWith(
                                          color: Colors.white,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                ),
                                CustomPaint(
                                  painter: PainterNoti(),
                                  child: const SizedBox(
                                    width: 12,
                                    height: 12,
                                  ),
                                ),
                                SizedBox(
                                    width: MediaQuery.of(context).size.height *
                                        0.12)
                              ],
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class PainterNoti extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint();
    Path path = Path();
    paint.color = Color(0xFFE378B0);
    path = Path();
    path.moveTo(-10, -10);
    path.lineTo(-10, 0);
    path.lineTo(2, -10);
    path.lineTo(2, -10);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}
