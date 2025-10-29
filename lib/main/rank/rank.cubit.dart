// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter_bloc/flutter_bloc.dart';

import 'rank.tab.dart';
import 'tab/tab.rank.cubit.dart';

class RankCubit extends Cubit<int> {
  RankCubit() : super(0);

  final Map<TabRank, TabRankCubit> tabBlocs = {
    TabRank.day: TabRankCubit(TabRank.day),
    TabRank.week: TabRankCubit(TabRank.week),
    TabRank.month: TabRankCubit(TabRank.month),
  };

  changePage(int value) {
    tabBlocs[TabRank.values[value]]?.getListIdolRank();
    emit(value);
  }
}
