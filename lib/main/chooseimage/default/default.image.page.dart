import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/main/chooseimage/choose.image.cubit.dart';
import 'package:ivy_influencer/main/chooseimage/choose.image.cubit.state.dart';

class DefaultImagePage extends StatelessWidget {
  const DefaultImagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: BlocBuilder<ChooseImageCubit, ChooseImageCubitState>(
        builder: (context, state) {
          var listUrl = state.listUrl;
          return GridView.builder(
            itemCount: listUrl.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisSpacing: 8,
                childAspectRatio: 1,
                mainAxisSpacing: 8,
                crossAxisCount: 3),
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  context.pop(listUrl[index]);
                },
                behavior: HitTestBehavior.translucent,
                child: Image.network(
                  listUrl[index],
                  fit: BoxFit.cover,
                  loadingBuilder: (BuildContext context, Widget child,
                      ImageChunkEvent? loadingProgress) {
                    if (loadingProgress == null) {
                      return child;
                    }
                    return Center(
                      child: CircularProgressIndicator(
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                                loadingProgress.expectedTotalBytes!
                            : null,
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
