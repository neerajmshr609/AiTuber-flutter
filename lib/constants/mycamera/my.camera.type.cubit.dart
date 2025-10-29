import 'package:flutter_bloc/flutter_bloc.dart';

class MyCameraTypeCubit extends Cubit<CameraType> {
  MyCameraTypeCubit() : super(CameraType.image);

  changeToImage() {
    emit(CameraType.image);
  }

  changeToVideo() {
    emit(CameraType.video);
  }
}

enum CameraType { image, video }
