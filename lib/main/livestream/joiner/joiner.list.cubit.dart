import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:ivy_influencer/my.life.cycle.dart';
import 'package:models/models.dart';
import 'package:repository_livestream/livestream.repository.dart';
import 'package:repository_socket/socket.repository.dart';

import '../../../constants/list.load.state.dart';

class JoinerListCubit extends Cubit<ListLoadState<JoinerLiveStreamModel>> {
  final LivestreamRepository _liveStreamRepository;
  final ScrollController scrollController = ScrollController();
  final IdolModel idol;
  bool isFirst = true;
  bool isFirstRemove = true;
  late StreamSubscription<JoinerLiveStreamModel> _streamJoiner;
  late StreamSubscription<JoinerLiveStreamModel> _streamJoinerOut;
  late LifecycleEventHandler observer;
  final int userId;

  JoinerListCubit(this.idol,
      {LivestreamRepository? livestreamRepository, required this.userId})
      : _liveStreamRepository = livestreamRepository ?? LivestreamRepository(),
        super(const ListLoadState()) {
    getListJoiner();
    scrollController.addListener(_onScroll);
    _streamJoiner = _liveStreamRepository.streamJoiner(idol).listen((event) {
      if (event.createId == 0) return;
      if (state.list.indexWhere((element) => element.createId == event.createId) > -1) return;
      emit(state.copyWith(list: [event, ...state.list]));
    });
    _streamJoinerOut =
        _liveStreamRepository.streamJoinerOut(idol).listen((event) {
      if (event.createId == 0) return;
      var newList = state.list.map((e) => e).toList();
      newList.removeWhere(
        (element) => element.createId == event.createId,
      );
      emit(state.copyWith(list: newList));
    });

    observer = LifecycleEventHandler(resumeCallBack: () async {
      checkListJoiner();
    }, isCloseServer: true);
    WidgetsBinding.instance.addObserver(observer);
  }

  void getListJoiner() async {
    emit(state.copyWith(
        status: ListLoadStatus.loading, isFullStatus: IsFullStatus.havemore));
    var data = await _liveStreamRepository.getJoiners(idol.id);
    emit(state.copyWith(status: ListLoadStatus.success, list: data));
  }

  @override
  Future<void> close() async {
    _streamJoiner.cancel();
    _streamJoinerOut.cancel();
     WidgetsBinding.instance.removeObserver(observer);
    return super.close();
  }

  Future<void> _onScroll() async {
    if (state.status == ListLoadStatus.loading) return;
    if ((scrollController.position.extentAfter < 100) &&
        (scrollController.position.extentBefore > 0)) {
      if (state.status != ListLoadStatus.loadmore &&
          state.isFullStatus != IsFullStatus.isfull) {
        emit(state.copyWith(status: ListLoadStatus.loadmore));
        var listAddMore = await _liveStreamRepository.getJoiners(
            idol.id, state.list.last.createTime);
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

  void checkListJoiner() async {
    if (!state.list.map((e) => e.id).contains(userId)) {
      var token = await MySharedPreferences.getToken();
      SocketRepository.reJoinRoom(token, idol.id);
    }
  }
}
