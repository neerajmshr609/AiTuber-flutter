// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';

class SettingCubitState extends Equatable {
  final bool permissionNotify;
  final bool notifyLivstream;
  final bool notifyMessages;
  const SettingCubitState({
    required this.permissionNotify,
    required this.notifyLivstream,
    required this.notifyMessages,
  });
  static get empty => const SettingCubitState(
      permissionNotify: false, notifyLivstream: false, notifyMessages: false);

  SettingCubitState copyWith({
    bool? permissionNotify,
    bool? notifyLivstream,
    bool? notifyMessages,
  }) {
    return SettingCubitState(
      permissionNotify: permissionNotify ?? this.permissionNotify,
      notifyLivstream: notifyLivstream ?? this.notifyLivstream,
      notifyMessages: notifyMessages ?? this.notifyMessages,
    );
  }

  @override
  List<Object> get props => [permissionNotify, notifyMessages, notifyLivstream];
}
