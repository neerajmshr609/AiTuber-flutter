part of 'conversation.bloc.dart';

abstract class ConversationState {
  const ConversationState();
}

class ConversationInitial extends ConversationState {}

class ConversationLoadingState extends ConversationState {}

class ConversationLoadingMoreState extends ConversationState {}

class ConversationSuccessState extends ConversationState {}
class ConversationReloadState extends ConversationState {}