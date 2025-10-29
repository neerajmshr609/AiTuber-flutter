import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/constants/gradient/my.gradient.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:models/models.dart';
import 'package:repository_login_bonus/login.bonus.repository.dart';

import '../../../constants/my.dialog.dart';

class DialogShowBonusInfo extends StatelessWidget {
  const DialogShowBonusInfo({super.key});

  @override
  Widget build(BuildContext context) {
    var bonus = context.read<LoginBonusRepository>().bonus;
    return MyDialog(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Text(
              MyString.plusCountTitleDialog,
              style: MyTextStyle.body1
                  .copyWith(fontSize: 16, fontWeight: FontWeight.w500, color: const Color(0xFF333333).withOpacity(0.8)),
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
            Center(
                child: Text(
              MyString.plusCountTitleDescription,
              style: MyTextStyle.body1
                  .copyWith(fontSize: 12, fontWeight: FontWeight.w500),
            )),
            const SizedBox(
              height: 10,
            ),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey[400]!),
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.grey[200]),
              child: Row(
                children: [
                  Container(
                    margin: const EdgeInsets.only(left: 10, right: 10),
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                        gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xFFECC9FF), Color(0xFFF7C3D3)]),
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(width: 2, color: Colors.white)),
                    child: Center(
                      child: Image.asset(
                        bonus?.image() ?? '',
                        fit: BoxFit.cover,
                        width: 50,
                        height: 50,
                      ),
                    ),
                  ),
                  Expanded(
                      child: Text(
                          '${bonus?.coins??0}${MyString.descriptionDay}',
                          style: MyTextStyle.body1.copyWith(
                              fontSize: 16, fontWeight: FontWeight.w700)))
                ],
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Center(
              child: ButtonNotClickMulti(
                  onTap: () {
                    context.pop();
                  },
                  child: Container(
                    width: 100,
                    height: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        gradient: MyGradient.gradientMain,
                        borderRadius: BorderRadius.circular(20)),
                    child:
                        const Text('OK', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500, fontSize: 16)),
                  )),
            ),
          ],
        ),
      ),
    );
  }
}

extension BonusModelExtension on BonusModel {
  String image() {
    switch (coins) {
      case 10:
        return MyImageAsset.oneCoint;
      case 20:
        return MyImageAsset.twoCoint;
      case 30:
        return MyImageAsset.threeCoint;
      case 50:
        return MyImageAsset.fiveCoint;
    }
    return MyImageAsset.oneCoint;
  }
}
