// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/bottonback.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:permission_handler/permission_handler.dart';
import 'setting.cubit.dart';
import 'setting.cubit.state.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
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
          MyString.titleSettingsPage,
          style: MyTextStyle.body1.copyWith(
              fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white),
        ),
        actions: const [
          SizedBox(
            width: 44,
          )
        ],
      ),
      body: BlocBuilder<SettingCubit, SettingCubitState>(
        builder: (context, state) {
          return Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            decoration: const BoxDecoration(color: Colors.white),
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      MyString.titleSettingsPage,
                      style: MyTextStyle.body1.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF333333)),
                    ),
                    SwitchCustom(
                      value: state.permissionNotify,
                      onChanged: (bool value) async {
                        openAppSettings();
                      },
                      gradientOn: const LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [Color(0xFFe3c4fa), Color(0xFFf2d4e8)]),
                      gradientOff: const LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [Color(0xFFdfdfe1), Color(0xFFe9e9eb)]),
                    ),
                  ],
                ),
                const Divider(
                  height: 40,
                  color: Color(0xFFBBBBBB),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      MyString.titleSettingsNotiLivestream,
                      style: MyTextStyle.body1.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF333333)),
                    ),
                    SwitchCustom(
                      value: state.permissionNotify && state.notifyLivstream,
                      onChanged: (bool value) async {
                        if (state.permissionNotify) {
                          context
                              .read<SettingCubit>()
                              .handleNotificationLivestream(value);
                        }
                      },
                      gradientOn: const LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [Color(0xFFa13aef), Color(0xFFd36fb3)]),
                      gradientOff: const LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [Color(0xFFdfdfe1), Color(0xFFe9e9eb)]),
                    ),
                  ],
                ),
                const Divider(
                  height: 40,
                  color: Color(0xFFBBBBBB),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      MyString.titleSettingsNotiMessage,
                      style: MyTextStyle.body1.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF333333)),
                    ),
                    SwitchCustom(
                      value: state.permissionNotify && state.notifyMessages,
                      onChanged: (bool value) async {
                        if (state.permissionNotify) {
                          context
                              .read<SettingCubit>()
                              .handleNotificationMessage(value);
                        }
                      },
                      gradientOn: const LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [Color(0xFFa13aef), Color(0xFFd36fb3)]),
                      gradientOff: const LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [Color(0xFFdfdfe1), Color(0xFFe9e9eb)]),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class SwitchCustom extends StatelessWidget {
  final bool value;
  final LinearGradient? gradientOn;
  final LinearGradient? gradientOff;
  final Function(bool) onChanged;
  const SwitchCustom({
    super.key,
    required this.value,
    required this.onChanged,
    this.gradientOn,
    this.gradientOff,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50,
      height: 30,
      decoration: BoxDecoration(
          gradient: value ? gradientOn : gradientOff,
          borderRadius: BorderRadius.circular(25)),
      child: ButtonNotClickMulti(
          onTap: () {
            onChanged(!value);
          },
          child: Row(
            mainAxisAlignment:
                value ? MainAxisAlignment.end : MainAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.all(2),
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(13),
                    boxShadow: [
                      BoxShadow(
                        color:
                            const Color.fromARGB(255, 0, 0, 0).withOpacity(0.2),
                        // spreadRadius: 5,
                        blurRadius: 2,
                        offset: const Offset(0, 0),
                      )
                    ]),
              ),
            ],
          )),
    );
  }
}
