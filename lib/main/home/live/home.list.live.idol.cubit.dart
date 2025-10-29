import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:models/models.dart';
import 'package:repository_home/home.repository.dart';

import '../../../constants/list.load.state.dart';

class HomeListLiveCubit extends Cubit<ListLoadState<RoomModel>> {
  final HomeRepository homeRepository;
  final ScrollController scrollController = ScrollController();

  HomeListLiveCubit({HomeRepository? homeRepository})
      : homeRepository = homeRepository ?? HomeRepository(),
        super(const ListLoadState()) {
    getListLiveIdol();
    scrollController.addListener(_onScroll);
  }

  getListLiveIdol() async {
    var token = await MySharedPreferences.getToken();
    emit(state.copyWith(
        status: ListLoadStatus.loading, isFullStatus: IsFullStatus.havemore));
    var data = await homeRepository.getListLiveRoom(token);
    emit(state.copyWith(status: ListLoadStatus.success, list: data));
  }

  Future<void> _onScroll() async {
    if (state.status == ListLoadStatus.loading) return;
    if ((scrollController.position.extentAfter < 100) &&
        (scrollController.position.extentBefore > 0)) {
      if (state.status != ListLoadStatus.loadmore &&
          state.isFullStatus != IsFullStatus.isfull) {
        emit(state.copyWith(status: ListLoadStatus.loadmore));
        var token = await MySharedPreferences.getToken();
        var listAddMore = await homeRepository.loadListLiveRoomMore(token);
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
    if (scrollController.position.extentBefore == 0 &&
        scrollController.position.extentAfter > 199) {
      getListLiveIdol();
    }
  }
}
