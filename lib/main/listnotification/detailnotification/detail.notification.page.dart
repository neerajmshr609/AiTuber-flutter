import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ivy_influencer/constants/bottonback.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:models/models.dart';

class DetailNotificationPage extends StatelessWidget {
  final NoticationModel noticationModel;
  const DetailNotificationPage({super.key, required this.noticationModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        toolbarHeight: 40,
        shadowColor: Colors.transparent,
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: <Color>[Color(0xff9190ed), Color(0xfff8c3d3)]),
          ),
        ),
       leading: const BuottonBackComponent(),
        centerTitle: true,
        title: Text(
          MyString.notificationListTitle,
          style: MyTextStyle.body1.copyWith(
              fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white),
        ),
        actions: const [
          SizedBox(
            width: 44,
          )
        ],
      ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        decoration: const BoxDecoration(color: Colors.white),
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                noticationModel.createdAt != null
                    ? DateFormat('yyyy/MM/dd    HH:mm').format(
                        DateTime.parse(noticationModel.createdAt ?? "")
                            .toLocal())
                    : "",
                style: MyTextStyle.body1.copyWith(
                    fontSize: 8,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF333333)),
              ),
              const SizedBox(height: 15),
              Text(
                noticationModel.message ?? "",
                style: MyTextStyle.body1.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF333333)),
              )
            ],
          ),
        ),
      ),
    );
  }
}
