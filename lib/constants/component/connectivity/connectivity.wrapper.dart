import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/component/connectivity/connectivity.dialog.dart';

import 'connectivity.cubit.dart';
import 'connectivity.cubit.state.dart';

class ConnectivityWrapper extends StatelessWidget {
  final Widget child;

  const ConnectivityWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ConnectivityCubit(),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Stack(
          children: [
            Positioned.fill(
              child: child,
            ),
            Positioned.fill(
              child: BlocBuilder<ConnectivityCubit, ConnectivityState>(
                builder: (context, state) {
                  if (state.status == Status.noInternet) {
                    return const ConnectivityDialog();
                  } else {
                    return const SizedBox.shrink();
                  }
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
