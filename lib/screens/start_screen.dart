import 'package:flutter/material.dart';
import 'package:personality_test/widgets/start_button.dart';

class StartScreen extends StatelessWidget {
  const StartScreen(this.startQuiz, {super.key});
  final void Function() startQuiz;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 40),
          Text(
            'Discover Your \nPersonality Type!\n💖 🗺️ \n🧠 📆',
            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20),
          StartButton(
            onTap: startQuiz,
            text: 'Start Test',
            icon: Icons.arrow_right_alt,
          ),
        ],
      ),
    );
  }
}
