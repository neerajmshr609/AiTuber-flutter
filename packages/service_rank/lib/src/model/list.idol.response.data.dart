// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:service_rank/src/model/idol.response.data.dart';
part 'list.idol.response.data.g.dart';

@JsonSerializable(explicitToJson: true)
class ListIdolResponseDataModel {
  final String? status;
  final String? message;
  final List<IdolResponseDataModel>? data;
  ListIdolResponseDataModel({
    this.status,
    this.message,
    this.data,
  });

  ListIdolResponseDataModel copyWith({
    String? status,
    String? message,
    List<IdolResponseDataModel>? data,
  }) {
    return ListIdolResponseDataModel(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  factory ListIdolResponseDataModel.fromJson(Map<String, dynamic> json) => _$ListIdolResponseDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$ListIdolResponseDataModelToJson(this);
}
