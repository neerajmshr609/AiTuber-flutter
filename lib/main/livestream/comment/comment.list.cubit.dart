import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:models/models.dart';
import 'package:repository_authentication/authentication.repository.dart';
import 'package:repository_livestream/livestream.repository.dart';

import '../../../constants/list.load.state.dart';

class CommentListCubit extends Cubit<ListLoadState<CommentLiveStreamModel>> {
  final LivestreamRepository _liveStreamRepository;
  final AuthenticationRepository authenRepository;
  final ScrollController scrollController = ScrollController();
  final RoomModel roomModel;
  late StreamSubscription<CommentLiveStreamModel> _streamComment;

  CommentListCubit(
      {required this.roomModel,
      LivestreamRepository? livestreamRepository,
      required this.authenRepository})
      : _liveStreamRepository = livestreamRepository ?? LivestreamRepository(),
        super(const ListLoadState()) {
    scrollController.addListener(_onScroll);
    startStreamComment();
  }
  startStreamComment() async {
    await getListComment();

    var userModel = authenRepository.currentUser;
    var lastComment =
        await _liveStreamRepository.getLastComment(roomModel.idol.id ?? -1);
    _streamComment = _liveStreamRepository
        .streamComment(roomModel.idol, lastComment.id ?? -1)
        .listen((event) async {
      var lastIdComment = -1;
      if (state.list.isNotEmpty) {
        lastIdComment = state.list.first.id ?? -1;
      }
      if ((event.id ?? -1) <= lastIdComment) return;
      if (event.createId != null &&
          (event.type == TypeComment.noti || event.createId != userModel?.id)) {
        emit(state.copyWith(list: [event, ...state.list]));
      }
    });
  }

  void addCommentOfUser(CommentLiveStreamModel commentLiveStreamModel) {
    emit(state.copyWith(list: [commentLiveStreamModel, ...state.list]));
  }

  Future<void> getListComment() async {
    var token = await MySharedPreferences.getToken();
    emit(state.copyWith(
        status: ListLoadStatus.loading, isFullStatus: IsFullStatus.havemore));
    var data = await _liveStreamRepository.getComments(roomModel.id, token);
    emit(state.copyWith(status: ListLoadStatus.success, list: data));
  }

  @override
  Future<void> close() async {
    _streamComment.cancel();
    return super.close();
  }

  Future<void> _onScroll() async {
    var token = await MySharedPreferences.getToken();
    if (state.status == ListLoadStatus.loading) return;
    if ((scrollController.position.extentAfter < 100) &&
        (scrollController.position.extentBefore > 0)) {
      if (state.status != ListLoadStatus.loadmore &&
          state.isFullStatus != IsFullStatus.isfull) {
        emit(state.copyWith(status: ListLoadStatus.loadmore));
        var listAddMore =
            await _liveStreamRepository.getCommentsMore(roomModel.id, token);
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
