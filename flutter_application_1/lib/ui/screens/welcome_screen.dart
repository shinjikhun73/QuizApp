import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
 const WelcomeScreen(this.startQuiz, {super.key});

 final void Function() startQuiz;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/quiz-logo.png',
          width: 500,
          ),
          const SizedBox(height: 80,),
          const Text('Try you best here',
          style: TextStyle(
            fontSize: 24,
            color: Colors.white
          ),
          ),
          const SizedBox(height: 80),
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 40),
              side: const BorderSide(
                color: Colors.white,
                width: 3,
              )
            ),
            onPressed: startQuiz,
            child: const Text('Start Quiz'),
          )
        ],
      ),
    );
  }
}