// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

part 'unseen.notification.model.g.dart';

@JsonSerializable()
class UnSeenNoticationModel {
  @JsonKey(name: 'all')
  final int? all;
  @JsonKey(name: 'user')
  final int? user;
  @JsonKey(name: 'campaign')
  final int? campaign;
  UnSeenNoticationModel({
    this.all,
    this.user,
    this.campaign,
  });

  factory UnSeenNoticationModel.fromJson(Map<String, dynamic> json) =>
      _$UnSeenNoticationModelFromJson(json);

  Map<String, dynamic> toJson() => _$UnSeenNoticationModelToJson(this);
  UnSeenNoticationModel copyWith({
    int? all,
    int? user,
    int? campaign,
  }) {
    return UnSeenNoticationModel(
      all: all ?? this.all,
      user: user ?? this.user,
      campaign: campaign ?? this.campaign,
    );
  }

  int countNotification() {
    int countAll = all ?? 0;
    int countUser = user ?? 0;
    int countCampaign = campaign ?? 0;
    return countAll + countUser + countCampaign;
  }
}
