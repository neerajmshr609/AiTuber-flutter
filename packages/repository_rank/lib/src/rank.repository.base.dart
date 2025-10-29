import 'package:models/models.dart';
import 'package:service_rank/rank.service.dart';

class RankRepository {
  final RankService _rankService;

  RankRepository({RankService? rankService})
      : _rankService = rankService ?? RankService();

  Future<List<IdolModel>> getIdolRank(String token, String key) async {
    return await _rankService.getIdolRank(token, key);
  }
}

var listTemp = [
  IdolModel(
      idolName: '日向さやか',
      avatarPath:
          'https://www.hindustantimes.com/ht-img/img/2023/07/13/550x309/oshi-ni-ko_1gvm_1685689785188_1689289392418.jpg'),
  IdolModel(
      idolName: '日向さやか',
      avatarPath:
          'https://img.freepik.com/premium-photo/cheerful-idol-anime-girl-with-bright-blue-hair-microphone-her-hand-singing-dancing-colorful-stage-manga-style-illustration-generative-ai_850000-9753.jpg'),
  IdolModel(
      idolName: '日向さやか',
      avatarPath:
          'https://www.tokyoweekender.com/wp-content/uploads/2023/06/Idol-Anime.jpg'),
  IdolModel(
      idolName: '日向さやか',
      avatarPath:
          'https://images-wixmp-ed30a86b8c4ca887773594c2.wixmp.com/f/901ea1b7-1e67-493e-99a8-2839231041f4/dfy6nfm-7b7d7ab8-5b24-4065-a30a-4456614bac5b.png/v1/fill/w_800,h_1000,q_70,strp/the__1_idol_by_anzatiridonia_dfy6nfm-pre.jpg?token=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJzdWIiOiJ1cm46YXBwOjdlMGQxODg5ODIyNjQzNzNhNWYwZDQxNWVhMGQyNmUwIiwiaXNzIjoidXJuOmFwcDo3ZTBkMTg4OTgyMjY0MzczYTVmMGQ0MTVlYTBkMjZlMCIsIm9iaiI6W1t7ImhlaWdodCI6Ijw9MTYwMCIsInBhdGgiOiJcL2ZcLzkwMWVhMWI3LTFlNjctNDkzZS05OWE4LTI4MzkyMzEwNDFmNFwvZGZ5Nm5mbS03YjdkN2FiOC01YjI0LTQwNjUtYTMwYS00NDU2NjE0YmFjNWIucG5nIiwid2lkdGgiOiI8PTEyODAifV1dLCJhdWQiOlsidXJuOnNlcnZpY2U6aW1hZ2Uub3BlcmF0aW9ucyJdfQ.7cazJfX_a6zbG8HvnWY1ksMizdeAABfDYx49TUXNosw'),
  IdolModel(
      idolName: '日向さやか',
      avatarPath:
          'https://www.hindustantimes.com/ht-img/img/2023/03/30/1600x900/oshi_no_ko_2023_debut_feature_1680143947530_1680143955672_1680143955672.webp'),
];
