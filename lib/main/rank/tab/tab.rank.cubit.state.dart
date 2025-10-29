// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';
import 'package:models/models.dart';

class TabRankState extends Equatable {
  final TabRankStatus status;
  final List<IdolModel> idols;
  const TabRankState({
    required this.status,
    required this.idols,
  });

  TabRankState copyWith({
    TabRankStatus? status,
    List<IdolModel>? idols,
  }) {
    return TabRankState(
      status: status ?? this.status,
      idols: idols ?? this.idols,
    );
  }

  @override
  List<Object> get props => [status, idols, idols.length];
}

enum TabRankStatus { initial, loading, success, loadmore }