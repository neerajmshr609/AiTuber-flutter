import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';

class BuottonBackComponent extends StatelessWidget {
  final Function()? onTap;
  const BuottonBackComponent({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return ButtonNotClickMulti(
        onTap: onTap ??
            () {
              context.pop();
            },
        child: const Icon(
          Icons.arrow_back_ios,
          color: Colors.white,
        ));
  }
}
