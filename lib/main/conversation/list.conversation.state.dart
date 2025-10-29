import 'package:equatable/equatable.dart';
import 'package:models/models.dart';

class ListConversationCubitState extends Equatable {
  final ListConversationStatus status;
  final List<ConversationModel> listConversationModel;
  const ListConversationCubitState({
    required this.status,
    required this.listConversationModel,
  });

  ListConversationCubitState copyWith({
    ListConversationStatus? status,
    List<ConversationModel>? listConversationModel,
  }) {
    return ListConversationCubitState(
      status: status ?? this.status,
      listConversationModel:
          listConversationModel ?? this.listConversationModel,
    );
  }

  @override
  List<Object> get props => [status, listConversationModel];
}

enum ListConversationStatus { initial, loading, success, error }
