import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:ivy_influencer/main/rank/rank.tab.dart';
import 'package:repository_rank/rank.repository.dart';

import 'tab.rank.cubit.state.dart';

class TabRankCubit extends Cubit<TabRankState> {
  final TabRank typeRank;
  final RankRepository _rankRepository;
  TabRankCubit(this.typeRank, {RankRepository? rankRepository})
      : _rankRepository = rankRepository ?? RankRepository(),
        super(const TabRankState(status: TabRankStatus.initial, idols: [])) {
    getListIdolRank();
  }

  void getListIdolRank() async {
     var token = await MySharedPreferences.getToken();
    emit(state.copyWith(status: TabRankStatus.loading)); 
    var idols = await _rankRepository.getIdolRank(token, typeRank.key);
    emit(state.copyWith(status: TabRankStatus.success, idols: idols));
  }
}
