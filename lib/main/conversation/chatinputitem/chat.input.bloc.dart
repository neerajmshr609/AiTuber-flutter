import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:models/models.dart';
import 'package:repository_conversation/conversation.repository.dart';

import 'chat.input.event.dart';
import 'chat.input.state.dart';

class ChatInputBloc extends Bloc<ChatInputEvent, ChatInputState> {
  final ConversationRepository _conversationRepository;
  final TextEditingController controllerChat = TextEditingController();

  final FocusNode focusNode = FocusNode();
  ChatInputBloc(this._conversationRepository) : super(ChatInputInitial()) {
    on<ChatInputFocusChatEvent>(_clickChatEvent);
    on<ChatInputUnFocusChatEvent>(_unfocusChatEvent);
    on<ChatInputClickRecordChatEvent>(_clickRecordChatEvent);
    on<ChatInputHaveTextChatEvent>(_haveTextChatEvent);
    on<ChatInputHaveNoneTextChatEvent>(_haveNoneChatEvent);
    on<ChatInputSendChatEvent>(_sendChatEvent);
    focusNode.addListener(() {
      if (!focusNode.hasFocus) {
        add(ChatInputUnFocusChatEvent());
      } else {
        add(ChatInputFocusChatEvent());
      }
    });
  }

  FutureOr<void> _clickChatEvent(
      ChatInputFocusChatEvent event, Emitter<ChatInputState> emit) {
    emit(ChatInputTextFocustingState());
    if (!focusNode.hasFocus) {
      Future.delayed(const Duration(milliseconds: 300), () {
        focusNode.requestFocus();
      });
    }
  }

  FutureOr<void> _unfocusChatEvent(
      ChatInputUnFocusChatEvent event, Emitter<ChatInputState> emit) {
    if (state is! ChatInputRecording) {
      emit(ChatInputTextUnFocustingState());
    }
  }

  FutureOr<void> _clickRecordChatEvent(
      ChatInputClickRecordChatEvent event, Emitter<ChatInputState> emit) {
    emit(ChatInputTextUnFocustingState());
    emit(ChatInputRecording());
  }

  FutureOr<void> _haveTextChatEvent(
      ChatInputHaveTextChatEvent event, Emitter<ChatInputState> emit) {
    emit(ChatInputChating());
  }

  FutureOr<void> _haveNoneChatEvent(
      ChatInputHaveNoneTextChatEvent event, Emitter<ChatInputState> emit) {
    emit(ChatInputTextFocustingState());
  }

  FutureOr<void> _sendChatEvent(
      ChatInputSendChatEvent event, Emitter<ChatInputState> emit) {}

  void clickInput() {
    // add(ChatInputFocusChatEvent());
  }

  void noneEmptyChatInput() {
    add(ChatInputHaveTextChatEvent());
  }

  void emptyChatInput() {
    add(ChatInputHaveNoneTextChatEvent());
  }

  void record() async {
    add(ChatInputClickRecordChatEvent());
  }

  Future<MessageModel?> send() async {
    var token = await MySharedPreferences.getToken();
    String content = controllerChat.text;
    controllerChat.clear();
    add(ChatInputHaveNoneTextChatEvent());
    if (content.isNotEmpty) {
      return await _conversationRepository.addMess(content, token);
    } else {
      return null;
    }
  }

  void unFocusAndFocus() {
    focusNode.unfocus();

    add(ChatInputFocusChatEvent());
  }

  void focus() {
    add(ChatInputFocusChatEvent());
  }
}
