part of 'conversation.bloc.dart';

abstract class ConversationEvent {
  const ConversationEvent();
}

class ConversationAddMessEvent extends ConversationEvent {}

class ConversationLoadMoreEvent extends ConversationEvent {
  ConversationLoadMoreEvent();
}

class ConversationLoadAllEvent extends ConversationEvent {
  ConversationLoadAllEvent();
}

class ConversationLoadingEvent extends ConversationEvent {
  ConversationLoadingEvent();
}

class ConversationReloadEvent extends ConversationEvent {
  ConversationReloadEvent();
}

class ConversationLoadingDoneEvent extends ConversationEvent {
  ConversationLoadingDoneEvent();
}

class ConversationLoadingFailEvent extends ConversationEvent {
  ConversationLoadingFailEvent();
}

class ConversationShowMessageStartEvent extends ConversationEvent {
  ConversationShowMessageStartEvent();
}

class ConversationHideMessageStartEvent extends ConversationEvent {
  ConversationHideMessageStartEvent();
}

class ConversationClickBntMessStartEvent extends ConversationEvent {
  ConversationClickBntMessStartEvent();
}

class AddNewMessFormUserEvent extends ConversationEvent {
  final MessageModel messageModel;

  AddNewMessFormUserEvent({required this.messageModel});
}
