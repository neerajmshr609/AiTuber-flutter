// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:models/models.dart';

class TutorialCubitState extends Equatable {
  final int currentPage;
  final List<TutorialModel> listTutorial;
  const TutorialCubitState({
    required this.currentPage,
    required this.listTutorial,
  });

  TutorialCubitState copyWith({
    int? currentPage,
     List<TutorialModel>? listTutorial,
  }) {
    return TutorialCubitState(
      currentPage: currentPage ?? this.currentPage,
      listTutorial: listTutorial ?? this.listTutorial,
    );
  }

  @override
  List<Object> get props => [currentPage, listTutorial];
}
