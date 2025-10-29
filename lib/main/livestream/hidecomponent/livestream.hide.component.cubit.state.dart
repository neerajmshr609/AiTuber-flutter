// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';

class LivestreamHideComponentCubitState extends Equatable {
  final HideComponentStatus status;
  const LivestreamHideComponentCubitState({
    required this.status,
  });

  LivestreamHideComponentCubitState copyWith({
    HideComponentStatus? status,
  }) {
    return LivestreamHideComponentCubitState(
      status: status ?? this.status,
    );
  }

  @override
  List<Object> get props => [status];
}

enum HideComponentStatus { hide, show }
