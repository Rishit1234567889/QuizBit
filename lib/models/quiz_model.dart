class QuizModel {
  final String title;
  final String coverImageUrl;
  final String verticalThmbUrl;
  final int entryFee;
  final int level;
  final int playCount;

  final int prizeMoney;
  final String description;
  final List<String> categories;

  QuizModel({
    required this.title,
    required this.coverImageUrl,
    required this.verticalThmbUrl,
    required this.entryFee,
    required this.level,
    required this.playCount,
    required this.prizeMoney,
    required this.description,
    required this.categories,
  });
}
