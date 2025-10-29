import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'register.cubit.dart';
import 'register.cubit.state.dart';
import 'stepone/stepone.page.dart';
import 'steptwo/steptwo.page.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RegisterCubit, RegisterCubitState>(
      builder: (context, state) {
        if (state.currentPage == 0) {
          return const SteponePage();
        }
        if (state.currentPage == 1) {
          return const SteptwoPage();
        }
        return const SizedBox.shrink();
      },
    );
  }
}
