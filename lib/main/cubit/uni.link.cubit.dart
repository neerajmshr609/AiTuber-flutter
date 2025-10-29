// ignore_for_file: public_member_api_docs, sort_constructors_first, implementation_imports
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:repository_authentication/src/authentication.repository.dart';
import 'package:repository_setting/setting.repository.dart';

class UniLinkHostCubit extends Cubit<String> {
  final SettingRepository settingRepository;
  UniLinkHostCubit(this.settingRepository)
      : super('') {
    getUniLinkImage();
  }

  getUniLinkImage() async {
    var uniLink = await settingRepository.getUniLink();
    emit(uniLink ?? '');
  }
}
