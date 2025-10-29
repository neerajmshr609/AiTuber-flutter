// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/constants/gradient/my.gradient.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:scroll_date_picker/scroll_date_picker.dart';

class ChooseDateBottom extends StatefulWidget {
  final String date;
  final Function(String) onChooseDate;
  const ChooseDateBottom({
    super.key,
    required this.date,
    required this.onChooseDate,
  });

  @override
  State<ChooseDateBottom> createState() => _ChooseDateBottomState();
}

class _ChooseDateBottomState extends State<ChooseDateBottom> {
  DateTime selectDate = DateTime(2000, 1, 1);
  @override
  void initState() {
    super.initState();
    if (widget.date != "") {
      selectDate = widget.date.toMyDateTime!;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10),
          Text(
            "   日付を選択してください",
            style: MyTextStyle.title1.copyWith(fontSize: 20),
          ),
          SizedBox(
            height: 200,
            child: ScrollDatePicker(
              minimumDate: DateTime(1900,1,1),
              maximumDate:DateTime.now(),
              selectedDate: selectDate,
              locale: const Locale('ko'),
              scrollViewOptions: const DatePickerScrollViewOptions(
                  year: ScrollViewDetailOptions(
                    label: '年',
                    margin: EdgeInsets.only(right: 8),
                  ),
                  month: ScrollViewDetailOptions(
                    label: '月',
                    margin: EdgeInsets.only(right: 8),
                  ),
                  day: ScrollViewDetailOptions(
                    label: '日',
                  )),
              onDateTimeChanged: (DateTime value) {
                setState(() {
                  selectDate = value;
                });
              },
            ),
          ),
          Center(
            child: Container(
              margin: EdgeInsets.only(bottom: 25),
              width: 80,
              height: 40,
              decoration: BoxDecoration(
                  gradient: MyGradient.gradientMain,
                  borderRadius: BorderRadius.circular(10)),
              child: ButtonNotClickMulti(
                onTap: () {
                  var time = selectDate.toMyString ?? '';
                  widget.onChooseDate(time);
                  Navigator.pop(context);
                },
                child: Center(
                  child: Text(
                    MyString.ok,
                    style: MyTextStyle.body1.copyWith(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w500),
                  ),
                ),
              ),
            ),
          )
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
