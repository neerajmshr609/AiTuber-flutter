import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/list.load.state.dart';
import 'package:photo_manager/photo_manager.dart';

class ChooseImageBloc extends Cubit<ListLoadState<AssetEntity>> {
  int totalEntitiesCount = 0;
  int currentPage = 0;
  AssetPathEntity? currentPath;
  final _sizePerPage = 20;
  final AssetEntity? currentImage;
  final ScrollController scrollController = ScrollController();

  ChooseImageBloc(this.currentImage) : super(const ListLoadState()) {
    scrollController.addListener(_onScroll);
  }

  void getImage(AssetPathEntity path) async {
    _loadingImage(path);
  }

  FutureOr<void> _loadingImage(AssetPathEntity path) async {
    currentPath = path;
    emit(state.copyWith(
        status: ListLoadStatus.loading, isFullStatus: IsFullStatus.havemore));
    totalEntitiesCount = await path.assetCountAsync;
    currentPage = 0;
    final List<AssetEntity> entities = await path.getAssetListPaged(
      page: currentPage,
      size: _sizePerPage,
    );
    currentPage++;
    emit(state.copyWith(status: ListLoadStatus.success, list: entities));
  }

  Future<void> _onScroll() async {
    if (state.status == ListLoadStatus.loading) return;
    if ((scrollController.position.extentAfter < 100) &&
        (scrollController.position.extentBefore > 0)) {
      if (state.status != ListLoadStatus.loadmore &&
          state.isFullStatus != IsFullStatus.isfull) {
        emit(state.copyWith(status: ListLoadStatus.loadmore));
        var listAddMore = await currentPath?.getAssetListPaged(
              page: currentPage,
              size: _sizePerPage,
            ) ??
            [];
        currentPage++;
        if (listAddMore.isEmpty) {
          emit(state.copyWith(
              status: ListLoadStatus.success,
              isFullStatus: IsFullStatus.isfull));
        } else {
          if (listAddMore.length + state.list.length == totalEntitiesCount) {
            emit(state.copyWith(
                status: ListLoadStatus.success,
                isFullStatus: IsFullStatus.isfull,
                list: [...state.list, ...listAddMore]));
          } else {
            emit(state.copyWith(
                status: ListLoadStatus.success,
                list: [...state.list, ...listAddMore]));
          }
        }
      }
    }
  }
}
