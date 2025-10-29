// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:models/models.dart';

class DetectTimeCubitState extends Equatable {
  final DetectTimeStatus status;
  const DetectTimeCubitState({
    required this.status,
  });

  DetectTimeCubitState copyWith({
    DetectTimeStatus? status,
    String? linkIdol,
    IdolModel? idolModel,
  }) {
    return DetectTimeCubitState(
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [status];
}

enum DetectTimeStatus { initial, foreground, background }
