// ignore_for_file: depend_on_referenced_packages

import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:models/models.dart';
import 'package:repository_conversation/conversation.repository.dart';
import 'list.conversation.state.dart';

class ListConversationCubit extends Cubit<ListConversationCubitState> {
  final ConversationRepository conversationRepository =
      ConversationRepository();
  final ScrollController scrollController = ScrollController();

  ListConversationCubit()
      : super(const ListConversationCubitState(
            status: ListConversationStatus.initial,
            listConversationModel: [])) {
    scrollController.addListener(_onScroll);
    getListConverSations();
  }

  getListConverSations() async {
    var token = await MySharedPreferences.getToken();
    var listData =
        await conversationRepository.getListConversation(token: token);
    emit(state.copyWith(
        status: ListConversationStatus.success,
        listConversationModel: listData));
  }

  handleReadAllMessage(ConversationModel conversationModel) async {
    var token = await MySharedPreferences.getToken();
    await conversationRepository.handleReadAllMessage(
        token: token, idolId: conversationModel.idol?.id ?? 0);
  }

  void _onScroll() {}

  @override
  Future<void> close() async {
    conversationRepository.close();
    return super.close();
  }
}
