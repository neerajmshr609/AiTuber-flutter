import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ivy_influencer/constants/color/color.asset.dart';
import 'package:ivy_influencer/constants/datepicker/choose.date.bottom.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';

import 'textstyle/text.style.asset.dart';

class ChooseDate extends StatelessWidget {
  final String date;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final String hintText;
  final TextStyle? hintStyle;
  final Function(String) onChooseDate;
  final double? height;
  final bool? isNull;
  const ChooseDate({
    super.key,
    required this.date,
    required this.hintText,
    this.firstDate,
    this.lastDate,
    required this.onChooseDate,
    this.hintStyle,
    this.height,
    this.isNull,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        showModalBottomSheet(
          context: context,
          builder: (BuildContext context) {
            return ChooseDateBottom(
              date: date,
              onChooseDate: (value) {
                if (value != "") {
                  onChooseDate(value);
                }
              },
            );
          },
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          (isNull == true)
              ? const Text(MyString.notNul,
                  style: TextStyle(
                      color: Color(0xffea0d36),
                      fontSize: 10,
                      fontWeight: FontWeight.w700))
              : const Row(),
          Container(
            height: height,
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                    color: (isNull == true)
                        ? MyColor.otherDanger
                        : const Color(0xFFBBBBBB),
                    width: 1)),
            padding: const EdgeInsets.all(5),
            child: Row(
              children: [
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                    child: date.isEmpty
                        ? Text(hintText,
                            style: hintStyle ??
                                MyTextStyle.body1.copyWith(color: Colors.grey))
                        : Text(date, style: MyTextStyle.body1)),
                const Icon(Icons.arrow_drop_down)
              ],
            ),
          ),
        ],
      ),
    );
  }
}

extension StringDateExtension on String {
  DateTime? get toMyDateTime {
    try {
      var format = DateFormat('yyyy/MM/dd');
      return format.parse(this);
    } catch (e) {
      return null;
    }
  }

  DateTime? get toMyTime {
    try {
      var format = DateFormat('yyyy/MM/dd HH:mm:ss');
      return format.parse(this);
    } catch (e) {
      return null;
    }
  }
}

extension DateStringExtension on DateTime {
  String? get toMyString {
    try {
      var format = DateFormat('yyyy/MM/dd');
      return format.format(this);
    } catch (e) {
      return null;
    }
  }
}
