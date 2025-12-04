import 'package:flutter/material.dart';
import 'package:flutter_application_1/ui/widget/question_summary.dart';
import '../../data/quiz_mock_data.dart';

class ScoreScreen extends StatelessWidget {
  const ScoreScreen({super.key, required this.chooseAnswer, required this.onRestart});

  final void Function() onRestart;
  final List<String> chooseAnswer;

  List<Map<String, Object>> getSummaryData() {

    final List<Map<String, Object>> result = [];
    for (var i =0; i<chooseAnswer.length;i++){
      final correctAnswerObject = questions[i].answerOptions.firstWhere(
        (option) => option.isCorrect,
        orElse: () => questions[i].answerOptions[0], 
      );
      result.add(
        {
          'questions_index': i,
          'question' : questions[i].questionText,
          'correct_answer': correctAnswerObject.answerText,
          'player_answer': chooseAnswer[i],
        }
      );
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    // final summaryData = getSummaryData();
    final numTotalQuestions = questions.length;
    final numCorrectQuestions = getSummaryData().where((data){
      return data['player_answer'] == data['correct_answer'];
    }).length;
    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Correct Answer $numCorrectQuestions / $numTotalQuestions Questions',
            style: const TextStyle(color: Colors.white),),
            const SizedBox(height: 20),
            QuestionSummary(summaryData: getSummaryData(),),
            const SizedBox(height: 20),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
              ), 
              onPressed: onRestart, 
              child: const Text('Restart quiz!!')),
          ],
        ),
      ),
    );
  }
}