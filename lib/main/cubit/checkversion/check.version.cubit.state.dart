// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:ivy_influencer/constants/update_checker.dart';

class CheckVersionCubitState extends Equatable {
  final bool latestVersion;
  final VersionStatus? versionStatus;
  const CheckVersionCubitState({
    required this.latestVersion,
    this.versionStatus,
  });

  CheckVersionCubitState copyWith({
    bool? latestVersion,
    VersionStatus? versionStatus,
  }) {
    return CheckVersionCubitState(
      latestVersion: latestVersion ?? this.latestVersion,
      versionStatus: versionStatus ?? this.versionStatus,
    );
  }

  @override
  List<Object?> get props => [latestVersion, versionStatus];
}
