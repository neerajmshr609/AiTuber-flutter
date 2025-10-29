// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:models/models.dart';

class CommentCubitState extends Equatable {
  final CommentStatus status;
  final List<CommentLiveStreamModel> comments;
  final List<String> listBlackWord;

  const CommentCubitState({
    this.status = CommentStatus.initial,
    this.comments = const [],
    this.listBlackWord = const [],
  });

  CommentCubitState copyWith({
    CommentStatus? status,
    List<CommentLiveStreamModel>? comments,
    List<String>? listBlackWord,
    bool? isBlackWord,
  }) {
    return CommentCubitState(
      status: status ?? this.status,
      comments: comments ?? this.comments,
      listBlackWord: listBlackWord ?? this.listBlackWord,
    );
  }

  @override
  List<Object> get props =>
      [status, comments, comments.length, listBlackWord.length];
}

enum CommentStatus { initial, focusComment }
