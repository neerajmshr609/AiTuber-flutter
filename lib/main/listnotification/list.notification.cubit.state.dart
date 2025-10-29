// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:ivy_influencer/constants/list.load.state.dart';
import 'package:models/models.dart';

class ListNotificationCubitState extends ListLoadState<NoticationModel> {
  final TypeNotifyStatus typeNotifyStatus;
  final UnSeenNoticationModel unSeenNoticationModel;

  const ListNotificationCubitState(
      {ListLoadStatus? status,
      IsFullStatus? isFullStatus,
      List<NoticationModel>? list,
      required this.typeNotifyStatus,
      required this.unSeenNoticationModel})
      : super(status: status, isFullStatus: isFullStatus, list: list);

  @override
  ListNotificationCubitState copyWith({
    ListLoadStatus? status,
    IsFullStatus? isFullStatus,
    List<NoticationModel>? list,
    TypeNotifyStatus? typeNotifyStatusNew,
    UnSeenNoticationModel? unSeenNoticationModelNew,
  }) {
    return ListNotificationCubitState(
      status: status ?? this.status,
      isFullStatus: isFullStatus ?? this.isFullStatus,
      list: list ?? this.list,
      typeNotifyStatus: typeNotifyStatusNew ?? typeNotifyStatus,
      unSeenNoticationModel: unSeenNoticationModelNew ?? unSeenNoticationModel,
    );
  }

  @override
  List<Object> get props {
    return [
      ...super.props,
      typeNotifyStatus,
      unSeenNoticationModel,
    ];
  }
}
