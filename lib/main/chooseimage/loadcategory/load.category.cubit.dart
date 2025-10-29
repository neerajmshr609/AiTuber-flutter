import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:photo_manager/photo_manager.dart';

class LoadCategoryCubit extends Cubit<List<AssetPathEntity>> {
  final FilterOptionGroup _filterOptionGroup = FilterOptionGroup(
    imageOption: const FilterOption(
      sizeConstraint: SizeConstraint(ignoreSize: true),
    ),
  );

  LoadCategoryCubit() : super([]) {
    getCategory();
  }

  getCategory() async {
    final List<AssetPathEntity> paths = await PhotoManager.getAssetPathList(
        onlyAll: false,
        filterOption: _filterOptionGroup,
        type: RequestType.common);
    if (paths.isEmpty) {
      return;
    } else {
      var pathHasImage = <AssetPathEntity>[];
      for (var element in paths) {
        var count = await element.assetCountAsync;
        if (count > 0) {
          pathHasImage.add(element);
        }
      }
      emit(pathHasImage);
    }
  }
}
