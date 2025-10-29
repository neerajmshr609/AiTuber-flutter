import 'package:photo_manager/photo_manager.dart';

abstract class ChooseImageEvent {}

class ChooseImageEventLoading extends ChooseImageEvent {
  final AssetPathEntity path;

  ChooseImageEventLoading(this.path);
}
