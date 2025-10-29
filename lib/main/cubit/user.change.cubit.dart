import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:models/models.dart';
import 'package:repository_authentication/authentication.repository.dart';

class UserChangeCubit extends Cubit<UserModel?> {
  final AuthenticationRepository _authenticationRepository;
  late StreamSubscription<UserModel?> _listenUser;
  UserChangeCubit(this._authenticationRepository) : super(null) {
    _listenUser = _authenticationRepository.user.listen((event) {
      emit(event);
    });
  }

  @override
  Future<void> close() {
    _listenUser.cancel();
    return super.close();
  }
}
