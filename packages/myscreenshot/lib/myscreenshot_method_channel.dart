import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'myscreenshot_platform_interface.dart';

/// An implementation of [MyscreenshotPlatform] that uses method channels.
class MethodChannelMyscreenshot extends MyscreenshotPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  static const methodChannel = MethodChannel('my_screenshot_plugin');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }

  static Future<String?> takeScreenshot() async {
		final String? path = await methodChannel.invokeMethod<String>('takeScreenshot');

		return path;
	} // takeScreenshot()

	/// Captures everything as is shown in user's device.
	///
	/// Returns a [List<int>] with the png data for the screenshot,
	/// or [null] if an error occurs.
	static Future<List<int>?> takeScreenshotImage(int quality) async {
		final List<int>? image = await methodChannel.invokeMethod('takeScreenshotImage', <String, dynamic>{"quality": quality});
		return image;
	}
}
