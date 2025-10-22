class Question {
  final String title;
  final List<String> choices;
  final int point;
  final String goodChoice;

  Question(
      {required this.title,
      required this.choices,
      required this.point,
      required this.goodChoice});
}

class Answer {
  final Question question;
  final String answerChoice;

  Answer({required this.question, required this.answerChoice});

  bool isGood() {
    return this.answerChoice == question.goodChoice;
  }
}

class Quiz {
  List<Player> players = [];
  List<Question> questions;
  List<Answer> answers = [];

  Quiz({required this.questions});

  void addPlayer(Player player) {
    this.players.add(player);
  }

  void addAnswer(Answer asnwer) {
    this.answers.add(asnwer);
  }

  int getScoreInPercentage() {
    int totalSCore = 0;
    for (Answer answer in answers) {
      if (answer.isGood()) {
        totalSCore++;
      }
    }
    return ((totalSCore / questions.length) * 100).toInt();
  }

  int getTotalInPoint() {
    int totalInPoint = 0;
    for (Answer answer in answers) {
      if (answer.isGood()) {
        totalInPoint += answer.question.point;
      }
    }
    return totalInPoint;
  }
}

class Player {
  final String name;

  Player({required this.name});
}
