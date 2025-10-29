import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/constants/gradient/my.gradient.dart';
import 'package:ivy_influencer/constants/my.dialog.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';

class BuyPointMoreDialog extends StatelessWidget {
  const BuyPointMoreDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return MyDialog(
        onClickOutSide: () {
          context.pop(false);
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                MyString.buypointNotEnoughTitle,
                style: MyTextStyle.body1
                    .copyWith(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              const SizedBox(
                height: 10,
              ),
              const Divider(
                color: Color(0xFFBBBBBB),
                height: 1,
                thickness: 1,
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                MyString.buyPointNotEnoughContent,
                style: MyTextStyle.body1
                    .copyWith(fontSize: 12, fontWeight: FontWeight.w500),
              ),
              const SizedBox(
                height: 20,
              ),
              Row(
                children: [
                  Expanded(
                    child: ButtonNotClickMulti(
                        onTap: () {
                          context.pop(false);
                        },
                        child: Container(
                          width: 100,
                          height: 40,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              color: Colors.grey,
                              borderRadius: BorderRadius.circular(20)),
                          child: const Text(
                              MyString.bntBuyPointNotEnoughNotAgree,
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16)),
                        )),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: ButtonNotClickMulti(
                        onTap: () {
                          context.pop(true);
                        },
                        child: Container(
                          width: 100,
                          height: 40,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              gradient: MyGradient.gradientMain,
                              borderRadius: BorderRadius.circular(20)),
                          child: const Text(MyString.bntBuyPointNotEnoughAgree,
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16)),
                        )),
                  ),
                ],
              )
            ],
          ),
        ));
  }
}
