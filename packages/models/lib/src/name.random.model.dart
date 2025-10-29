class NameRandomModel {
  final List<String> listNameOfMale;
  final List<String> listNameOfFemale;

  NameRandomModel(
      {required this.listNameOfMale, required this.listNameOfFemale});

  NameRandomModel copyWith(
      {List<String>? listNameOfMale, List<String>? listNameOfFemale}) {
    return NameRandomModel(
      listNameOfMale: listNameOfMale ?? this.listNameOfMale,
      listNameOfFemale: listNameOfFemale ?? this.listNameOfFemale,
    );
  }
}
