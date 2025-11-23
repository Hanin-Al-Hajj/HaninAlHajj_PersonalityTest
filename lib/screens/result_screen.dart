import 'package:flutter/material.dart';
import 'package:personality_test/models/personality.dart';
import 'package:personality_test/widgets/start_button.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.resultPersonality,
    required this.onRestart,
  });

  final Personality resultPersonality;
  final void Function() onRestart;

  @override
  Widget build(BuildContext context) {
    final resultText = personalityMessage[resultPersonality]!;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 40),

            Text(
              resultText,
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            StartButton(
              onTap: onRestart,
              text: 'Restart Test ',
              icon: Icons.refresh,
            ),
          ],
        ),
      ),
    );
  }
}
