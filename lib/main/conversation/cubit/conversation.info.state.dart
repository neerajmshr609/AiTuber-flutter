import 'package:equatable/equatable.dart';
import 'package:models/models.dart';

class ConversationInfoState extends Equatable {
  final ConversationModel info;
  final ConversationInfoStatus status;
  const ConversationInfoState({
    required this.info,
    required this.status,
  });

  factory ConversationInfoState.none() => ConversationInfoState(
      info: ConversationModel(), status: ConversationInfoStatus.initial);

  ConversationInfoState copyWith({
    ConversationModel? info,
    ConversationInfoStatus? status,
  }) {
    return ConversationInfoState(
      info: info ?? this.info,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [info, status];
}

enum ConversationInfoStatus { initial, loading, success, error }
