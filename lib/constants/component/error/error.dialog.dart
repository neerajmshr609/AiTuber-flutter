import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/component/error/error.cubit.dart';
import 'package:ivy_influencer/constants/my.dialog.dart';

import '../../button.not.click.multi.dart';
import '../../gradient/my.gradient.dart';

class ErrorDialog extends StatefulWidget {
  Widget? child;
  ErrorDialog({super.key, this.child});

  @override
  State<ErrorDialog> createState() => _ErrorDialogState();
}

class _ErrorDialogState extends State<ErrorDialog> {
   @override
  void deactivate() {
    super.deactivate();
    context.read<ErrorCubit>().closeDialog();
  }

  @override
  Widget build(BuildContext context) {
    return MyDialog(
      onClickOutSide: () {
        // context.read<ErrorCubit>().closeDialog();
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          widget.child ?? Center(
            child: ButtonNotClickMulti(
                onTap: () {
                  context.pop();
                },
                child: Container(
                  width: 120,
                  height: 50,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      gradient: MyGradient.gradientMain,
                      borderRadius: BorderRadius.circular(10)),
                  child:
                      const Text('OK', style: TextStyle(color: Colors.white)),
                )),
          ),
        ],
      ),
    );
  }
}
