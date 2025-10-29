import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'joiner.total.cubit.dart';

class TotalJoinerComponent extends StatelessWidget {
  const TotalJoinerComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<JoinerTotalCubit, int>(
      builder: (context, total) {
        return Row(children: [
          const SizedBox(
            width: 10,
          ),
          const Icon(
            Icons.remove_red_eye_outlined,
            color: Colors.white,
          ),
          const SizedBox(
            width: 3,
          ),
          Text(
            total.toString(),
            style: const TextStyle(
              color: Colors.white,
            ),
          )
        ]);
      },
    );
  }
}
