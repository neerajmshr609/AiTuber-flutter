enum TabGift {
  classic(text : '定番', key: 'classic'),
  show(text : '演出', key: 'show'),
  special(text : 'スペシャル', key: 'special'),;

  const TabGift({required this.text, required this.key});
  final String text;
  final String key;
}
