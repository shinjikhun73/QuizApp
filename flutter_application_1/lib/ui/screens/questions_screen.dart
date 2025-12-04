import 'package:flutter/material.dart';
import '../../data/quiz_mock_data.dart'; 
import 'package:flutter_application_1/ui/widget/asnwer_button.dart';


class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key, required this.onSelectedAnswer});

  final void Function(String answer) onSelectedAnswer;
  @override
  State<QuestionsScreen> createState() => _QuestionsScreenState();
}

class _QuestionsScreenState extends State<QuestionsScreen> {
 
  var currentQuestionIndex = 0;

  void answerQuestion(String selectedAnswer) {
    widget.onSelectedAnswer(selectedAnswer);
    setState(() {
      currentQuestionIndex++;
    });
  }

  @override
  Widget build(BuildContext context) {
   
    final currentQuestion = questions[currentQuestionIndex]; 
    return Center(
      child: Container(

        margin: const EdgeInsets.all(40), 
        child: Column(       
          mainAxisSize: MainAxisSize.min, 
          crossAxisAlignment: CrossAxisAlignment.stretch, 
          children: [
            Text(
              currentQuestion.questionText,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 50),
            ...currentQuestion.answerOptions.map((answer) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 15),
                child: AnswerButton(
                  text: answer.answerText,                
                  onTap: (){
                    answerQuestion(answer.answerText);
                  },
                ),
              );
            }).toList(),           
            //const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}