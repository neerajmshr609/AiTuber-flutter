// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/boxshadown/box.shadown.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/main/loginbonus/dialog/dialog.show.bonus.info.dart';
import 'package:models/models.dart';

class ComponentItemBonus extends StatelessWidget {
  final BonusModel bonusModel;
  final bool? isDayBonus;
  final bool? isReceived;
  const ComponentItemBonus(
      {super.key, required this.bonusModel, this.isDayBonus, this.isReceived});

  @override
  Widget build(BuildContext context) {
    return (bonusModel.dayOfNumber != 7)
        ? Stack(
            children: [
              Positioned.fill(
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Column(
                        children: [
                          SizedBox(height: 15),
                          Expanded(
                            child: Container(
                              padding: (isDayBonus == true ||
                                      !isEven(bonusModel.dayOfNumber ?? 0))
                                  ? EdgeInsets.all(2)
                                  : null,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(5),
                                gradient: LinearGradient(
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                    colors: (isDayBonus == true)
                                        ? const [
                                            Color(0xFFF5BD04),
                                            Color(0xFFF4C94B),
                                            Color(0xFFF8D150),
                                            Color(0xFFFFFFFF),
                                            Color(0xFFD49025),
                                            Color(0xFFEAB73F),
                                            Color(0xFFD18B1C),
                                          ]
                                        : !isEven(bonusModel.dayOfNumber ?? 0)
                                            ? const [
                                                Color(0xFFA139EF),
                                                Color(0xFFDB73B9)
                                              ]
                                            : [
                                                Color(0xFFFFFFFF),
                                                Color(0xFFFFFFFF)
                                              ]),
                              ),
                              child: Container(
                                decoration: BoxDecoration(
                                  border: (isDayBonus == true ||
                                          !isEven(bonusModel.dayOfNumber ?? 0))
                                      ? null
                                      : Border.all(
                                          width: 2, color: Colors.white),
                                  borderRadius: BorderRadius.circular(5),
                                  boxShadow: [MyBoxShadow.shadowItemLoginBonus],
                                  gradient: LinearGradient(
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                      colors: (isDayBonus == true)
                                          ? const [
                                              Color(0xFFFFD29D),
                                              Color(0xFFF7F2C3)
                                            ]
                                          : const [
                                              Color(0xFFECC9FF),
                                              Color(0xFFF7C3D3)
                                            ]),
                                ),
                                child: Center(
                                  child: Image.asset(
                                    bonusModel.image(),
                                    fit: BoxFit.cover,
                                    // width: 50,
                                    // height: 50,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned.fill(
                        child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text("x${bonusModel.coins ?? 0} ",
                                style: MyTextStyle.body1.copyWith(
                                  color: Color(0xFF333333),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  shadows: MyBoxShadow.boderWhiteText,
                                )),
                          ],
                        ),
                      ],
                    )),
                    Positioned.fill(
                      child: (isReceived == true)
                          ? Column(
                              children: [
                                SizedBox(height: 15),
                                Expanded(
                                  child: Container(
                                      padding: EdgeInsets.all(15),
                                      decoration: BoxDecoration(
                                        color:
                                            Color(0xFF111111).withOpacity(0.7),
                                        borderRadius: BorderRadius.circular(5),
                                      ),
                                      child: Image.asset(
                                        MyImageAsset.iconReceiveBonus,
                                        fit: BoxFit.contain,
                                      )),
                                ),
                              ],
                            )
                          : SizedBox.shrink(),
                    )
                  ],
                ),
              ),
              Positioned.fill(
                child: Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(left: 1, right: 1),
                      decoration: BoxDecoration(
                          color: (isDayBonus == true)
                              ? null
                              : const Color(0xFFFF5A79),
                          gradient: (isDayBonus == true)
                              ? LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: const [
                                      Color(0xFFFF9900),
                                      Color(0xFFF5BF00)
                                    ])
                              : null,
                          borderRadius: BorderRadius.circular(10)),
                      height: 20,
                      child: Center(
                          child: Text(
                        "${bonusModel.dayOfNumber}日目",
                        style: MyTextStyle.body1.copyWith(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: Colors.white),
                      )),
                    ),
                  ],
                ),
              ),
              Positioned.fill(
                child: (isReceived == true)
                    ? Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.only(left: 1, right: 1),
                            decoration: BoxDecoration(
                                color: Color(0xFF111111).withOpacity(0.7),
                                borderRadius: BorderRadius.circular(10)),
                            height: 20,
                          ),
                        ],
                      )
                    : SizedBox.shrink(),
              ),
            ],
          )
        : Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                bottom: -20,
                right: -20,
                top: 0,
                left: 0,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Column(
                        children: [
                          const SizedBox(height: 15),
                          Expanded(
                              child: Container(
                            padding: EdgeInsets.all(13),
                            decoration: BoxDecoration(
                                color: Colors.white,
                                image: DecorationImage(
                                    image: AssetImage(
                                      MyImageAsset.backgroundGiftBonus,
                                    ),
                                    fit: BoxFit.contain),
                                borderRadius: BorderRadius.circular(5)),
                            child: Center(
                              child: Image.asset(
                                MyImageAsset.iconGiftBonus,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ))
                        ],
                      ),
                    ),
                    Positioned.fill(
                        child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(MyString.contentBonusLogin,
                                style: MyTextStyle.body1.copyWith(
                                  color: Color(0xFF333333),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  shadows: MyBoxShadow.boderWhiteText,
                                )),
                          ],
                        ),
                        SizedBox(height: 3)
                      ],
                    )),
                    Positioned.fill(
                      child: Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.only(left: 1, right: 1),
                            decoration: BoxDecoration(
                                color: (isDayBonus == true)
                                    ? null
                                    : const Color(0xFFFF5A79),
                                gradient: (isDayBonus == true)
                                    ? LinearGradient(
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                        colors: const [
                                            Color(0xFFFF9900),
                                            Color(0xFFF5BF00)
                                          ])
                                    : null,
                                borderRadius: BorderRadius.circular(12)),
                            height: 24,
                            child: Center(
                                child: Text(
                              "${bonusModel.dayOfNumber}日目",
                              style: MyTextStyle.body1.copyWith(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white),
                            )),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
  }
}

bool isEven(int number) {
  return number % 2 == 0;
}
