class QuestionModel {
  final String question;
  final String option1;
  final String option2;
  final String option3;
  final String option4;
  final String correctOpt;
  final String questionImageUrl;
  final int queMoney;

  QuestionModel({
    required this.question,
    required this.option1,
    required this.option2,
    required this.option3,
    required this.option4,
    required this.correctOpt,
    required this.questionImageUrl,
    required this.queMoney
  });

}