// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:ivy_influencer/main/chooseimage/choose.image.tab.dart';

class ChooseImageCubitState extends Equatable {
  final List<String> listUrl;
  final TabChooseImage? tabChooseImage;
  const ChooseImageCubitState({
    required this.listUrl,
    this.tabChooseImage,
  });

  ChooseImageCubitState copyWith({
    List<String>? listUrl,
    TabChooseImage? tabChooseImage,
  }) {
    return ChooseImageCubitState(
      listUrl: listUrl ?? this.listUrl,
      tabChooseImage: tabChooseImage ?? this.tabChooseImage,
    );
  }

  @override
  List<Object?> get props => [listUrl, tabChooseImage];
}
