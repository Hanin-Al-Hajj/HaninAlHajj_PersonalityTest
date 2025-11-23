import 'package:flutter/material.dart';
import 'package:personality_test/data/questions.dart';
import 'package:personality_test/models/personality.dart';
import 'package:personality_test/screens/question_screen.dart';
import 'package:personality_test/screens/result_screen.dart';
import 'package:personality_test/screens/start_screen.dart';

class PersonalityTestApp extends StatefulWidget {
  const PersonalityTestApp({super.key});

  @override
  State<PersonalityTestApp> createState() => _PersonalityTestAppState();
}

class _PersonalityTestAppState extends State<PersonalityTestApp> {
  String activeScreen = 'start-screen';
  int currentQuestionIndex = 0;
  Map<Personality, int> personalityScores = {
    Personality.thinker: 0,
    Personality.feeler: 0,
    Personality.planner: 0,
    Personality.adventurer: 0,
  };

  void startTest() {
    setState(() {
      activeScreen = 'question-screen';
      currentQuestionIndex = 0;
      personalityScores = {
        Personality.thinker: 0,
        Personality.feeler: 0,
        Personality.planner: 0,
        Personality.adventurer: 0,
      };
    });
  }

  void selectAnswer(Personality personality) {
    personalityScores[personality] = personalityScores[personality]! + 1;
    if (currentQuestionIndex < questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
      });
    } else {
      setState(() {
        activeScreen = 'result-screen';
      });
    }
  }

  Personality getResultPersonality() {
    Personality result = Personality.thinker;
    int maxScore = 0;
    personalityScores.forEach((personality, score) {
      if (score > maxScore) {
        maxScore = score;
        result = personality;
      }
    });
    return result;
  }

  void restartTest() {
    setState(() {
      activeScreen = 'start-screen';
      currentQuestionIndex = 0;
      personalityScores = {
        Personality.thinker: 0,
        Personality.feeler: 0,
        Personality.planner: 0,
        Personality.adventurer: 0,
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget screen = StartScreen(startTest);

    if (activeScreen == 'question-screen') {
      screen = QuestionScreen(
        selectAnswer: selectAnswer,
        currentQuestionIndex: currentQuestionIndex,
      );
    }
    if (activeScreen == 'result-screen') {
      screen = ResultScreen(
        resultPersonality: getResultPersonality(),
        onRestart: restartTest,
      );
    }
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(color: Color.fromARGB(255, 19, 55, 70)),
        child: screen,
      ),
    );
  }
}
