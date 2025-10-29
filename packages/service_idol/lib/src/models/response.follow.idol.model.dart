import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'response.follow.idol.model.g.dart';

@JsonSerializable(explicitToJson: true)
class ResponseFollowIdolModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'message')
  final String? message;
  @JsonKey(name: 'detail')
  final String? detail;

  ResponseFollowIdolModel({
    this.status,
    this.message,
    this.detail,
  });

  ResponseFollowIdolModel copyWith({
    String? status,
    String? message,
    String? detail,
    IdolModel? idolModel,
    bool? followed,
  }) {
    return ResponseFollowIdolModel(
      status: status ?? this.status,
      message: message ?? this.message,
      detail: detail ?? this.detail,
    );
  }

  factory ResponseFollowIdolModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseFollowIdolModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseFollowIdolModelToJson(this);
}
