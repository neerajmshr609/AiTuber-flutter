import 'package:flutter/material.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/my.gift.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:models/models.dart';

class GiftIteam extends StatelessWidget {
  final GiftLiveStreamModel gift;
  const GiftIteam({super.key, required this.gift});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: (MediaQuery.of(context).size.width - 90) / 3,
          height: (MediaQuery.of(context).size.width - 90) / 3,
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                    offset: const Offset(5, 5),
                    blurRadius: 8,
                    color: const Color(0xff000000).withOpacity(0.25),
                    spreadRadius: 0)
              ]),
          child: Column(
            children: [
              SizedBox(
                  width: (MediaQuery.of(context).size.width - 90) / 3 - 20,
                  height: (MediaQuery.of(context).size.width - 90) / 3 - 20,
                  child: MyGiftNormal(path: gift.iconPath)),
              FittedBox(
                child: Text(
                  gift.name ?? "",
                  style: MyTextStyle.body1.copyWith(
                      fontSize: 10,
                      color: Colors.black,
                      fontWeight: FontWeight.w700),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              )
            ],
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "${gift.point ?? 0}",
              style: MyTextStyle.body1.copyWith(
                  fontSize: 15,
                  color: Colors.black,
                  fontWeight: FontWeight.w700),
            ),
            Image.asset(
              MyImageAsset.iconCoin,
              width: 25,
              height: 25,
              fit: BoxFit.cover,
            ),
          ],
        )
      ],
    );
  }
}
