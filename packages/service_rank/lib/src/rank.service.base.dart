import 'package:models/models.dart';
import 'package:service_base/service_base.dart';

import 'model/list.idol.response.data.dart';

class RankService extends BaseService {
  Future<List<IdolModel>> getIdolRank(String token, String typeRank) async {
    var listData = await get<List<IdolModel>>(
      route: 'idols/idols_ranking?period=$typeRank',
      headers: {
        "Authorization": token.isEmpty
            ? 'eyJhbGciOiJIUzI1NiJ9.eyJ1c2VyX2lkIjoyLCJleHAiOjE2OTU5NzU1Njh9.vJQzOfauuhxs6DDsG0--0HVCiWe-X-J085R3bsR9AKg'
            : token,
        "Content-Type": "application/json"
      },
      onConvert: (mapData) {
        var listIdol = ListIdolResponseDataModel.fromJson(mapData ?? {})
                .data
                ?.map((e) => e.toIdolModel())
                .toList() ??
            [];
        var rank = 0;
        if (listIdol.isNotEmpty) {
          listIdol.first = listIdol.first.copyWith(rank: rank);
          for (var i = 1; i < listIdol.length; i++) {
            if (listIdol[i - 1].totalPoint == listIdol[i].totalPoint) {
              listIdol[i] = listIdol[i].copyWith(rank: rank);
            } else {
              rank += 1;
              listIdol[i] = listIdol[i].copyWith(rank: rank);
            }
          }
        }
        return listIdol;
      },
    );
    return listData ?? [];
  }
}
