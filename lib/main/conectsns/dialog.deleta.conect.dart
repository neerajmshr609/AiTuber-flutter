import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/constants/gradient/my.gradient.dart';
import 'package:ivy_influencer/constants/my.dialog.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';

class DiaLogComfirmDelete extends StatelessWidget {
  final String name;
  const DiaLogComfirmDelete({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return MyDialog(
      child: Column(
        children: [
          Text(
           MyString.titleDisconectSns,
            style: MyTextStyle.body1
                .copyWith(fontSize: 16, fontWeight: FontWeight.w500),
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
                      child: const Text(MyString.close,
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
                      child: const Text(MyString.cancelContentSns,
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
    );
  }
}
