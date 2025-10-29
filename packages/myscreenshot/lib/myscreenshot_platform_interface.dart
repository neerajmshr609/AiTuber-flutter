import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'myscreenshot_method_channel.dart';

abstract class MyscreenshotPlatform extends PlatformInterface {
  /// Constructs a MyscreenshotPlatform.
  MyscreenshotPlatform() : super(token: _token);

  static final Object _token = Object();

  static MyscreenshotPlatform _instance = MethodChannelMyscreenshot();

  /// The default instance of [MyscreenshotPlatform] to use.
  ///
  /// Defaults to [MethodChannelMyscreenshot].
  static MyscreenshotPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [MyscreenshotPlatform] when
  /// they register themselves.
  static set instance(MyscreenshotPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
