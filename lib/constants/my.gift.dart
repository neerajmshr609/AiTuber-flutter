import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'assets/image.asset.dart';

class MyGiftNormal extends StatelessWidget {
  final String? path;
  final bool isCircle;
  const MyGiftNormal({super.key, required this.path, this.isCircle = false});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      var width = constraints.constrainWidth();
      return SizedBox(
        width: width,
        height: width,
        child: CachedNetworkImage(
          imageUrl: path!,
          errorWidget: (context, error, stackTrace) {
            return Image.asset(MyImageAsset.giftPlaceHolder);
          },
        ),
      );
    });
  }
}
