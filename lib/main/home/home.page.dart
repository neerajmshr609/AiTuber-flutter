// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/component/appbar.page.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/main/home/home.cubit.dart';
import 'package:ivy_influencer/main/home/livestreamschedule/livestream.schedule.component.dart';
import 'package:repository_authentication/authentication.repository.dart';

import '../../constants/strings/string.asset.dart';
import 'cubitcomponent/date.schedule.cubit.dart';
import 'follower/home.list.follower.component.dart';
import 'home.cubit.state.dart';
import 'live/home.list.live.idol.component.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with AutomaticKeepAliveClientMixin {
  final AuthenticationRepository authenticationRepositor =
      AuthenticationRepository();
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return BlocBuilder<HomeCubit, HomeCubitState>(
      builder: (context, state) {
        return Container(
          decoration: BoxDecoration(
              image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage(MyImageAsset.backgroundRegister))),
          child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: const AppBarPage(
              title: MyString.homeTitle,
            ),
            body: Container(
              color: Colors.white,
              height: MediaQuery.of(context).size.height,
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(left: 10.0, right: 10, top: 10),
                      child: ListFollowerComponent(),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 10.0, bottom: 5),
                      child: Text(
                        MyString.homeLiveIdolTitle,
                        style: MyTextStyle.body1.copyWith(
                            fontSize: 14,
                            color: const Color(0xFF333333),
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(left: 10.0, right: 10),
                      child: ListLiveIdolComponent(),
                    ),
                    Padding(
                      padding:
                          const EdgeInsets.only(left: 10.0, top: 20, bottom: 5),
                      child: Row(
                        children: [
                          Text(
                            MyString.homeHistoryLiveIdolTitle,
                            style: MyTextStyle.body1.copyWith(
                                fontSize: 14,
                                color: const Color(0xFF333333),
                                fontWeight: FontWeight.w600),
                          ),
                          Container(
                              margin: const EdgeInsets.only(left: 3),
                              width: 18,
                              child: Image.asset(MyImageAsset.iconOclock))
                        ],
                      ),
                    ),
                    Expanded(
                      child: BlocProvider(
                        create: (context) => DateScheduleCubit(
                          dateSchedule: state.dateSchedule,
                          homeRepository:
                              context.read<HomeCubit>().homeRepository,
                        ),
                        child: const LivestreamScheduleComponent(),
                      ),
                    ),
                  ]),
            ),
          ),
        );
      },
    );
  }

  @override
  bool get wantKeepAlive => true;
}
