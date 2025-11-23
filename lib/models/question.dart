import 'package:personality_test/models/answer.dart';

class Question {
  final String text;
  final List<Answer> answers;

  const Question(this.text, this.answers);
}
