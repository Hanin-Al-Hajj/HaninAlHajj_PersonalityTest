import 'package:flutter/material.dart';
import 'package:personality_test/data/questions.dart';
import 'package:personality_test/models/personality.dart';
import 'package:personality_test/widgets/answer_button.dart';

class QuestionScreen extends StatelessWidget {
  const QuestionScreen({
    required this.selectAnswer,
    required this.currentQuestionIndex,
    super.key,
  });
  final void Function(Personality pesonality) selectAnswer;
  final int currentQuestionIndex;

  @override
  Widget build(BuildContext context) {
    final currentQuestion = questions[currentQuestionIndex];
    return Container(
      padding: EdgeInsets.all(40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            currentQuestion.text,
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20),
          ...currentQuestion.answers.map((answer) {
            return AnswerButton(
              answerText: answer.text,
              onTap: () {
                selectAnswer(answer.personality);
              },
            );
          }),
        ],
      ),
    );
  }
}
