// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:models/models.dart';
import 'package:repository_livestream/livestream.repository.dart';

import 'comment.cubit.state.dart';

class CommentCubit extends Cubit<CommentCubitState> {
  final LivestreamRepository _livestreamRepository;
  final RoomModel roomModel;
  final FocusNode commentFoucus = FocusNode();
  final TextEditingController controllerComment = TextEditingController();

  final GlobalKey<FormState> keyForm = GlobalKey<FormState>();

  CommentCubit(this.roomModel, {LivestreamRepository? livestreamRepository})
      : _livestreamRepository = livestreamRepository ?? LivestreamRepository(),
        super(const CommentCubitState()) {
    commentFoucus.addListener(() {
      if (commentFoucus.hasFocus) {
        emit(state.copyWith(status: CommentStatus.focusComment));
      } else {
        emit(state.copyWith(status: CommentStatus.initial));
      }
    });
    getListBlackWord();
  }

  void getListBlackWord() async {
    var listBlackWord = await _livestreamRepository.getListBlackWord();
    emit(state.copyWith(listBlackWord: listBlackWord));
  }

  Future<CommentLiveStreamModel?> send(UserModel? currentUser) async {
    if (currentUser == null) return null;
    if (controllerComment.text.isEmpty) {
      commentFoucus.unfocus();
      return null;
    }
    var token = await MySharedPreferences.getToken();
    if (keyForm.currentState?.validate() ?? false) {
      String content = controllerComment.text;
      controllerComment.clear();
      commentFoucus.unfocus();
      var responseSendComment = await _livestreamRepository.sendComment(
          roomModel: roomModel, comment: content, token: token);
      if (responseSendComment) {
        CommentLiveStreamModel commentLiveStreamModel = CommentLiveStreamModel(
          currentUser.avatarPath,
          currentUser.nickName,
          content,
          null,
          DateFormat('yyyy/MM/dd HH:mm:ss').format(DateTime.now()),
          currentUser.id,
          TypeComment.chat
        );
        return commentLiveStreamModel;
      }
    }
    return null;
  }

  String? validate(String? text) {
    for (var element in state.listBlackWord) {
      if (controllerComment.text.toUpperCase().contains(element)) {
        return MyString.isBlackWord;
      }
    }
    return null;
  }
}
