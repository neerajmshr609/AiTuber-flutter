
import 'myscreenshot_platform_interface.dart';

class Myscreenshot {
  Future<String?> getPlatformVersion() {
    return MyscreenshotPlatform.instance.getPlatformVersion();
  }
}
