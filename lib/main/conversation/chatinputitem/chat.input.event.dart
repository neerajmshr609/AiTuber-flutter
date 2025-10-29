abstract class ChatInputEvent {}

class ChatInputFocusChatEvent extends ChatInputEvent {}

class ChatInputUnFocusChatEvent extends ChatInputEvent {}

class ChatInputClickRecordChatEvent extends ChatInputEvent {}

class ChatInputHaveTextChatEvent extends ChatInputEvent {}

class ChatInputHaveNoneTextChatEvent extends ChatInputEvent {}

class ChatInputSendChatEvent extends ChatInputEvent {}
