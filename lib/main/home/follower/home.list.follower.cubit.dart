import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:models/models.dart';
import 'package:repository_home/home.repository.dart';

import '../../../constants/list.load.state.dart';

class HomeListFollowerCubit extends Cubit<ListLoadState<RoomModel>> {
  final HomeRepository _homeRepository;
  final ScrollController scrollController = ScrollController();

  HomeListFollowerCubit({HomeRepository? homeRepository})
      : _homeRepository = homeRepository ?? HomeRepository(),
        super(const ListLoadState()) {
    getListFollower();
    scrollController.addListener(_onScroll);
  }

   getListFollower() async {
    var token = await MySharedPreferences.getToken();
    emit(state.copyWith(
        status: ListLoadStatus.loading, isFullStatus: IsFullStatus.havemore));
    var data = await _homeRepository.getListFollow(token);
    emit(state.copyWith(status: ListLoadStatus.success, list: data));
  }

  Future<void> _onScroll() async {
    var token = await MySharedPreferences.getToken();
    if (state.status == ListLoadStatus.loading) return;
    if ((scrollController.position.extentAfter < 100) &&
        (scrollController.position.extentBefore > 0)) {
      if (state.status != ListLoadStatus.loadmore &&
          state.isFullStatus != IsFullStatus.isfull) {
        emit(state.copyWith(status: ListLoadStatus.loadmore));
        var listAddMore = await _homeRepository.loadListFollowMore(token);
        if (listAddMore.isEmpty) {
          emit(state.copyWith(
              status: ListLoadStatus.success,
              isFullStatus: IsFullStatus.isfull));
        } else {
          emit(state.copyWith(
              status: ListLoadStatus.success,
              list: [...state.list, ...listAddMore]));
        }
      }
    }
  }
}
