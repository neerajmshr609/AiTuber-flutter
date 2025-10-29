import 'package:flutter/material.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import '../constant/constant.drawer.dart';

class ItemButtonDrawer extends StatelessWidget {
  final DrawerType drawerType;
  final bool isEnd;
  const ItemButtonDrawer(
      {super.key, required this.drawerType, required this.isEnd});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
          border: Border(
              bottom: isEnd
                  ? BorderSide.none
                  : const BorderSide(
                      width: 1,
                      color: Color(0xffbbbbbb),
                    ))),
      child: InkWell(
        onTap: () {
          drawerType.function(context);
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              drawerType.name,
              style: MyTextStyle.heading5.copyWith(
                fontSize: 14,
                color: const Color(0xff333333),
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              size: 15,
              color: Color(0xffbbbbbb),
            )
          ],
        ),
      ),
    );
  }
}
