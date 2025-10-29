import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:ivy_influencer/main/main.cubit.dart';
import 'package:models/models.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:repository_conversation/conversation.repository.dart';

import 'cubit/have.new.mess.cubit.dart';

part 'conversation.event.dart';
part 'conversation.state.dart';

class ConversationBloc extends Bloc<ConversationEvent, ConversationState> {
  ConversationModel conversationModel;
  final ConversationRepository conversationRepository;
  final ScrollController scrollController = ScrollController();
  late Stream<List<MessageModel>> streamMessage;
  final HaveNewMessCubit messCubit;
  final MainCubit mainCubit;
  bool isStart = true;
  ConversationBloc(
    this.messCubit,
    this.mainCubit,
    this.conversationRepository, {
    required this.conversationModel,
  }) : super(ConversationLoadingState()) {
    conversationRepository.updateConversationId(conversationModel.id);

    on<ConversationLoadMoreEvent>(_onLoadMore);
    on<ConversationLoadAllEvent>(_onLoadAll);
    on<ConversationReloadEvent>(_onReload);
    on<ConversationClickBntMessStartEvent>(backFirstMessage);
    on<AddNewMessFormUserEvent>(addNewMessFormUserEvent);
    add(ConversationLoadAllEvent());
    scrollController.addListener(_onScroll);
  }

  List<MessageModel> get listMess => conversationRepository.messes;

  FutureOr<void> _onLoadMore(
      ConversationLoadMoreEvent event, Emitter<ConversationState> emit) async {
    var token = await MySharedPreferences.getToken();
    if (state is! ConversationLoadingMoreState &&
        !conversationRepository.isFull) {
      emit(ConversationLoadingMoreState());
      await conversationRepository.loadMessageMore(
          conversationModel.id ?? -1, token);
      emit(ConversationSuccessState());
    }
  }

  FutureOr<void> _onLoadAll(
      ConversationLoadAllEvent event, Emitter<ConversationState> emit) async {
    var token = await MySharedPreferences.getToken();
    emit(ConversationLoadingState());
    await conversationRepository.loadAllMessage(
        conversationModel.id ?? -1, token);
    if(isStart) {
      conversationRepository.init(_onAddNewMess);
      isStart = false;
    }
    emit(ConversationSuccessState());
  }

  void _onScroll() {
    if ((scrollController.position.extentAfter < 100) &&
        (scrollController.position.extentBefore > 0)) {
      if (state is! ConversationLoadingMoreState &&
          !conversationRepository.isFull) {
        add(ConversationLoadMoreEvent());
      }
    }
    if (scrollController.position.extentBefore > 100) {
      messCubit.outSideMess();
    } else {
      if (messCubit.state.isAddNew) {
        conversationRepository.mergeMess();
        add(ConversationReloadEvent());
        messCubit.onAddMessDone();
      }
      messCubit.inSideMess();
    }
  }

  Future<void> addNewMessFormUserEvent(
      AddNewMessFormUserEvent event, Emitter<ConversationState> emit) async {
    _onAddNewMess(event.messageModel);
  }

  Future<void> backFirstMessage(ConversationClickBntMessStartEvent event,
      Emitter<ConversationState> emit) async {
    scrollController.animateTo(
      0.0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  _onAddNewMess(MessageModel message) async {
    if (mainCubit.state.pageNumber == 5) {
      var token = await MySharedPreferences.getToken();
      await conversationRepository.handleReadAllMessage(
          token: token, idolId: conversationModel.idol?.id ?? 0);
    }

    if (messCubit.state.isOutsideView) {
      conversationRepository.addMessToTemp(message);
      messCubit.onHaveNewMess();
    } else {
      conversationRepository.addMessToList(message);
      add(ConversationReloadEvent());
    }
  }

  FutureOr<void> _onReload(event, Emitter<ConversationState> emit) {
    emit(ConversationReloadState());
    emit(ConversationSuccessState());
  }

  @override
  Future<void> close() async {
    conversationRepository.close();
    isStart = true;
    return super.close();
  }

  void scrollToStart() {
    scrollController.animateTo(0,
        duration: const Duration(milliseconds: 900), curve: Curves.linear);
  }

  void sendFileMedia(AssetEntity? asset) async {
    if (asset != null) {
      if (asset.type == AssetType.image) {
        conversationRepository.sendFileImage((await asset.file)!);
      } else {
        conversationRepository.sendFileVideo((await asset.file)!);
      }
    }
  }
}
