// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:models/models.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';

import 'component/layout.step.two.dart';

class SteptwoCubitState extends Equatable {
  final SteptwoStatus status;
  final Gender gender;
  final String date;
  final AssetEntity? avatarFile;
  final String? avatarUrl;
  final String? name;
  final String? nameRead;
  final CheckDate? checkDate;
  final TypeFileAvatar typeFileAvatar;
  const SteptwoCubitState({
    required this.status,
    required this.gender,
    required this.date,
    this.avatarFile,
    this.name,
    this.nameRead,
    this.avatarUrl,
    this.checkDate,
    required this.typeFileAvatar,
  });

  static get empty => const SteptwoCubitState(
      status: SteptwoStatus.initial,
      gender: Gender.male,
      date: '',
      typeFileAvatar: TypeFileAvatar.initial);
  SteptwoCubitState copyWith({
    SteptwoStatus? status,
    Gender? gender,
    String? date,
    String? name,
    String? nameRead,
    AssetEntity? avatarFile,
    String? avatarUrl,
    CheckDate? checkDate,
    TypeFileAvatar? typeFileAvatar,
  }) {
    return SteptwoCubitState(
      gender: gender ?? this.gender,
      date: date ?? this.date,
      nameRead: nameRead ?? this.nameRead,
      name: name ?? this.name,
      avatarFile: avatarFile ?? this.avatarFile,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      checkDate: checkDate ?? this.checkDate,
      typeFileAvatar: typeFileAvatar ?? this.typeFileAvatar,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [
        status,
        gender,
        date,
        avatarFile,
        avatarUrl,
        typeFileAvatar,
        name,
        nameRead,
        checkDate
      ];
}

enum SteptwoStatus { initial, loading, success, error, cacheRegister }

enum GenderCharacter { male, female }
