part of 'have.new.mess.cubit.dart';

class HaveNewMessState {
  final bool isOutsideView;
  final bool isAddNew;
  HaveNewMessState({
    required this.isOutsideView,
    required this.isAddNew,
  });

  factory HaveNewMessState.none() =>
      HaveNewMessState(isAddNew: false, isOutsideView: false);

  HaveNewMessState copyWith({
    bool? isOutsideView,
    bool? isAddNew,
  }) {
    return HaveNewMessState(
      isOutsideView: isOutsideView ?? this.isOutsideView,
      isAddNew: isAddNew ?? this.isAddNew,
    );
  }
}
