// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:models/models.dart';

class MainCubitState extends Equatable {
  final MainStatus status;
  final int pageNumber;
  final int? pageNumberGoToConversation;
  final ConversationModel? conversationModel;
  const MainCubitState({
    required this.status,
    required this.pageNumber,
    this.pageNumberGoToConversation,
    this.conversationModel,
  });

  MainCubitState copyWith({
    MainStatus? status,
    int? pageNumber,
    int? pageNumberGoToConversation,
    ConversationModel? conversationModel,
  }) {
    return MainCubitState(
      status: status ?? this.status,
      pageNumber: pageNumber ?? this.pageNumber,
      pageNumberGoToConversation:
          pageNumberGoToConversation ?? this.pageNumberGoToConversation,
      conversationModel: conversationModel ?? this.conversationModel,
    );
  }

  @override
  List<Object?> get props =>
      [status, pageNumber, conversationModel, pageNumberGoToConversation];
}

enum MainStatus { initial, loading, success, error }

enum MainPageTab {
  home, 
  rank, 
  notification,
  follower,
  listconversation,
  conversation
}