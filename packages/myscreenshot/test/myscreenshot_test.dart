import 'package:flutter_test/flutter_test.dart';
import 'package:myscreenshot/myscreenshot.dart';
import 'package:myscreenshot/myscreenshot_platform_interface.dart';
import 'package:myscreenshot/myscreenshot_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockMyscreenshotPlatform
    with MockPlatformInterfaceMixin
    implements MyscreenshotPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final MyscreenshotPlatform initialPlatform = MyscreenshotPlatform.instance;

  test('$MethodChannelMyscreenshot is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelMyscreenshot>());
  });

  test('getPlatformVersion', () async {
    Myscreenshot myscreenshotPlugin = Myscreenshot();
    MockMyscreenshotPlatform fakePlatform = MockMyscreenshotPlatform();
    MyscreenshotPlatform.instance = fakePlatform;

    expect(await myscreenshotPlugin.getPlatformVersion(), '42');
  });
}
