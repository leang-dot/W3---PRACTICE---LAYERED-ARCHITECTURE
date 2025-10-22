import 'package:my_first_project/domain/quiz.dart';
import 'package:my_first_project/ui/quiz_console.dart';
import 'package:test/test.dart';

main() {
  List<Question> questions = [
    Question(
        title: 'Capital of France?',
        choices: ["Paris", "London", "Rome"],
        point: 10,
        goodChoice: 'Paris'),
    Question(
        title: '2 + 2 = ?',
        choices: ["2", "4", "5"],
        point: 50,
        goodChoice: '4')
  ];

  Quiz quiz = Quiz(questions: questions);
  QuizConsole console = QuizConsole(quiz: quiz);

  test('Test ', () {
    // Check something
    expect(quiz.getScoreInPercentage(), equals(100));
  });
  test('Test point', () {
    // Check something
    expect(quiz.getTotalInPoint(), equals(60));
  });

  console.startQuiz();
}
