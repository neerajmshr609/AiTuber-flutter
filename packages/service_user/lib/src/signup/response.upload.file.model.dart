// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
part 'response.upload.file.model.g.dart';

@JsonSerializable()
class ResponseUploadFileModel {
  final String? status;
  final String? message;
  final String? data;
  ResponseUploadFileModel({
    this.status,
    this.message,
    this.data,
  });

  ResponseUploadFileModel copyWith({
    String? status,
    String? message,
    String? data,
  }) {
    return ResponseUploadFileModel(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  factory ResponseUploadFileModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseUploadFileModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseUploadFileModelToJson(this);
}
