// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:ivy_influencer/constants/list.load.state.dart';
import 'package:models/models.dart';

class HomeCubitState extends Equatable {
  final HomeStatus status;
  final List<LivestreamScheduleModel> dataLivestreamSchedule;
  final String dateSchedule;
  final IsFullStatus isFullStartStatus;
  final IsFullStatus isFullEndStatus;
  final DocumentSnapshot? startAfterDoc;
  final DocumentSnapshot? endBeforeDoc;
  const HomeCubitState({
    required this.status,
    required this.dataLivestreamSchedule,
    required this.dateSchedule,
    required this.isFullStartStatus,
    required this.isFullEndStatus,
    this.endBeforeDoc,
    this.startAfterDoc,
  });

  HomeCubitState copyWith({
    HomeStatus? status,
    List<LivestreamScheduleModel>? dataLivestreamSchedule,
    String? dateSchedule,
    IsFullStatus? isFullStartStatus,
    IsFullStatus? isFullEndStatus,
    DocumentSnapshot? startAfterDoc,
    DocumentSnapshot? endBeforeDoc,
  }) {
    return HomeCubitState(
      status: status ?? this.status,
      dataLivestreamSchedule:
          dataLivestreamSchedule ?? this.dataLivestreamSchedule,
      dateSchedule: dateSchedule ?? this.dateSchedule,
      isFullStartStatus: isFullStartStatus ?? this.isFullStartStatus,
      isFullEndStatus: isFullEndStatus ?? this.isFullEndStatus,
      startAfterDoc: startAfterDoc ?? this.startAfterDoc,
      endBeforeDoc: endBeforeDoc ?? this.endBeforeDoc,
    );
  }

  @override
  List<Object?> get props => [
        status,
        dataLivestreamSchedule,
        dataLivestreamSchedule.length,
        dateSchedule,
        isFullStartStatus,
        isFullEndStatus,
        startAfterDoc,
        endBeforeDoc
      ];
}

enum HomeStatus { initial, loading, success, reload, loadMore }
