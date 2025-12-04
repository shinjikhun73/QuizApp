import 'package:flutter/material.dart';
import 'package:flutter_application_1/ui/screens/questions_screen.dart';
import 'package:flutter_application_1/ui/screens/score_screen.dart';
import './ui/screens/welcome_screen.dart';
import './data/quiz_mock_data.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  List<String> selectedAnswers = [];
  var activeScreen = 'welcome-screen';


  void switchScreen(){
    setState(() {
      activeScreen = 'question-screen';
    });
  }

  void chooseAnswer(String answer){
    selectedAnswers.add(answer);

    if (selectedAnswers.length == questions.length){
      setState(() {
        activeScreen = 'score-screen';
      });
    }
  }

  void restart(){
    setState(() {
      selectedAnswers = [];
      activeScreen = 'questions-screen';
    });
  }

  @override
  Widget build(BuildContext context) {
    // final screenWidget = activeScreen == 'welcome-screen' 
    //     ? WelcomeScreen(switchScreen)
    //     : QuestionsScreen();

    Widget screenWidget = WelcomeScreen(switchScreen);
    if (activeScreen == 'question-screen'){
      screenWidget = QuestionsScreen(onSelectedAnswer:chooseAnswer);
    }

    if(activeScreen == 'score-screen'){
      screenWidget = ScoreScreen(
        chooseAnswer: selectedAnswers,
        onRestart: restart,
      );
    }
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.fromARGB(255, 6, 122, 255),
                Color.fromARGB(255, 11, 60, 100)
              ]
            )
          ),
          child: screenWidget,
        ),
      ),
    );
  }
}