enum TabRank {
  day(text: 'デイリー', key: 'DAY'),
  week(text: 'ウィークリー', key: 'WEEK'),
  month(text: 'マンスリー', key: 'MONTH'),
  ;

  const TabRank({required this.text, required this.key});
  final String text;
  final String key;
}

extension GetTime on TabRank {
  String get timeShow {
    switch (this) {
      case TabRank.day:
        return generateDateRangeString();
      case TabRank.week:
        return generateLastWeekString();
      case TabRank.month:
        return generateLastMonthString();
      default:
        return "";
    }
  }
}

String generateDateRangeString() {
  DateTime currentDate = DateTime.now();
  DateTime previousDate = currentDate.subtract(const Duration(days: 1));
  int previousDay = previousDate.day;
  int previousMonth = previousDate.month;
  String result = '$previousMonth月$previousDay日 00:00〜23:59';
  return result;
}

String generateLastWeekString() {
  DateTime currentDate = DateTime.now();
  DateTime lastWeekStart =
      currentDate.subtract(Duration(days: currentDate.weekday + 6));
  DateTime lastWeekEnd =
      currentDate.subtract(Duration(days: currentDate.weekday));
  String result =
      '${lastWeekStart.month}月${lastWeekStart.day}日〜${lastWeekEnd.month}月${lastWeekEnd.day}日';

  return result;
}

String generateLastMonthString() {
  DateTime currentDate = DateTime.now();
  DateTime lastMonthStart =
      DateTime(currentDate.year, currentDate.month - 1, 1);
  DateTime lastMonthEnd = DateTime(currentDate.year, currentDate.month, 0);
  String result =
      '${lastMonthStart.month}月${lastMonthStart.day}日〜${lastMonthEnd.month}月${lastMonthEnd.day}日';

  return result;
}
