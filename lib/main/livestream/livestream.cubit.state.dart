// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:models/models.dart';

class LivestreamCubitState extends Equatable {
  final LivestreamStatus status;
  final LivestreamLoadingStatus statusLoading;
  final String? linkIdol;
  final IdolModel? idolModel;
  const LivestreamCubitState({
    required this.status,
    required this.statusLoading,
    this.linkIdol,
    this.idolModel,
  });

  LivestreamCubitState copyWith({
    LivestreamStatus? status,
    LivestreamLoadingStatus? statusLoading,
    String? linkIdol,
    IdolModel? idolModel,
  }) {
    return LivestreamCubitState(
      status: status ?? this.status,
      statusLoading: statusLoading ?? this.statusLoading,
      linkIdol: linkIdol ?? this.linkIdol,
      idolModel: idolModel ?? this.idolModel,
    );
  }

  @override
  List<Object?> get props => [status, linkIdol, idolModel, statusLoading];
}

enum LivestreamStatus { initial, loading, loadingDone, success, error }

enum LivestreamLoadingStatus { initial, loadingDone }
