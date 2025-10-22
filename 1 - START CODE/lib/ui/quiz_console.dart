import 'dart:io';

import '../domain/quiz.dart';

class QuizConsole {
  Quiz quiz;
  Player? player;
  QuizConsole({required this.quiz});

  void startQuiz() {
    print('--- Welcome to the Quiz ---\n');
    while (true) {
      stdout.write('Your name: ');
      String? userInput = stdin.readLineSync();

      if (userInput != null && userInput.isNotEmpty) {
        player = Player(name: userInput);
        quiz.addPlayer(player!);
      } else {
        break;
      }

      for (var question in quiz.questions) {
        print('Question: ${question.title} - (${question.point} points) ');
        print('Choices: ${question.choices}');
        stdout.write('Your answer: ');
        String? userInput = stdin.readLineSync();

        // Check for null input
        if (userInput != null && userInput.isNotEmpty) {
          Answer answer = Answer(question: question, answerChoice: userInput);
          quiz.addAnswer(answer);
        } else {
          print('No answer entered. Skipping question.');
        }

        print('');
      }

      int score = quiz.getScoreInPercentage();
      int point = quiz.getTotalInPoint();
      print('--- Quiz Finished ---');
      print('${player!.name}, Your score: $score % correct');
      print('${player!.name}, Your score: in points: $point');
      print('Player: ${player!.name} \tscore:$point');
    }
  }
}
