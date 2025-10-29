import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/component/appbar.page.dart';
import 'package:ivy_influencer/main/rank/rank.tab.dart';
import '../../constants/assets/image.asset.dart';
import '../../constants/strings/string.asset.dart';
import '../../constants/tab.bar.menu.dart';
import '../../constants/textstyle/text.style.asset.dart';
import 'rank.cubit.dart';
import 'tab/tab.rank.component.dart';
import 'tab/tab.rank.cubit.dart';

class RankPage extends StatefulWidget {
  const RankPage({super.key});

  @override
  State<RankPage> createState() => _RankPageState();
}

class _RankPageState extends State<RankPage>
    with AutomaticKeepAliveClientMixin {
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage(MyImageAsset.backgroundRegister))),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: const AppBarPage(title: MyString.rankTitle),
        body: DefaultTabController(
          length: 3,
          child: Container(
            color: Colors.white,
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TabBarMenu(
                  tabBar: TabBar(
                    onTap: (value) {
                      context.read<RankCubit>().changePage(value);
                    },
                    labelColor: Colors.black,
                    labelStyle: MyTextStyle.title1,
                    unselectedLabelStyle: MyTextStyle.title1,
                    labelPadding: EdgeInsets.zero,
                    indicatorWeight: 0.1,
                   indicatorColor: const Color(0xff9190ed).withOpacity(0),
                    tabs: TabRank.values
                        .map((tab) => Tab(
                              icon: BlocBuilder<RankCubit, int>(
                                  builder: (context, currentTab) {
                                return Container(
                                    height: double.infinity,
                                    margin: const EdgeInsets.symmetric(
                                        vertical: 4, horizontal: 4),
                                    alignment: Alignment.center,
                                    decoration: const BoxDecoration(
                                      color: Colors.white,
                                    ),
                                    child: Text(tab.text,
                                        style: MyTextStyle.body2));
                              }),
                            ))
                        .toList(),
                  ),
                ),
                Expanded(
                  child: TabBarView(
                      physics: const NeverScrollableScrollPhysics(),
                      children: TabRank.values
                          .map((tab) => BlocProvider<TabRankCubit>.value(
                                value: context.read<RankCubit>().tabBlocs[tab]!,
                                child:  TabRankComponent(timeShow: tab.timeShow),
                              ))
                          .toList()),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
