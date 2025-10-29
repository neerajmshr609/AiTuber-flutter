// ignore_for_file: depend_on_referenced_packages

import 'package:bloc/bloc.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:repository_conversation/conversation.repository.dart';

import 'conversation.info.state.dart';

class ConversationInfoCubit extends Cubit<ConversationInfoState> {
  final ConversationRepository repository;
  ConversationInfoCubit(this.repository) : super(ConversationInfoState.none()) {
    getInfo();
  }

  void getInfo() async {
    emit(state.copyWith(status: ConversationInfoStatus.loading));
    var token = await MySharedPreferences.getToken();
    var conversation = await repository.getConversationWithIdolId(token: token);
    if (conversation == null) {
      emit(state.copyWith(status: ConversationInfoStatus.error));
    } else {
      final conversationModel = conversation;
      emit(state.copyWith(
          status: ConversationInfoStatus.success, info: conversationModel));
    }
  }
}
