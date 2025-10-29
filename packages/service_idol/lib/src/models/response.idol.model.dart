import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'response.idol.model.g.dart';

@JsonSerializable(explicitToJson: true)
class ResponseIdolModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'message')
  final String? message;
  @JsonKey(name: 'detail')
  final String? detail;
  @JsonKey(name: 'data')
  final HandleResponseDataModel? data;

  ResponseIdolModel({
    this.status,
    this.message,
    this.detail,
    this.data,
  });

  ResponseIdolModel copyWith({
    String? status,
    String? message,
    String? detail,
    HandleResponseDataModel? data,
  }) {
    return ResponseIdolModel(
      status: status ?? this.status,
      message: message ?? this.message,
      detail: detail ?? this.detail,
      data: data ?? this.data,
    );
  }

  factory ResponseIdolModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseIdolModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseIdolModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class HandleResponseDataModel {
  @JsonKey(name: 'idol')
  final IdolModel? idol;
  @JsonKey(name: 'followed')
  final bool? followed;
  @JsonKey(name: 'follower_count')
  final int? followerCount;
  HandleResponseDataModel({
    this.idol,
    this.followed,
    this.followerCount,
  });

  HandleResponseDataModel copyWith({
    IdolModel? idol,
    bool? followed,
    int? followerCount,
  }) {
    return HandleResponseDataModel(
      idol: idol ?? this.idol,
      followed: followed ?? this.followed,
      followerCount: followerCount ?? this.followerCount,
    );
  }

  factory HandleResponseDataModel.fromJson(Map<String, dynamic> json) =>
      _$HandleResponseDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$HandleResponseDataModelToJson(this);
}
