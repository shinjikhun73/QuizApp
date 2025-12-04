import 'package:flutter/material.dart';
//import 'package:flutter_application_1/data/quiz_mock_data.dart';

class QuestionSummary extends StatelessWidget {
  const QuestionSummary({required this.summaryData,super.key});

  final List<Map<String, Object>> summaryData;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 600,
      child: SingleChildScrollView(
        child: Column(
          children: summaryData.map((data) {
            return Row(children: [
              Text(((data['questions_index'] as int)+1).toString(),
              style: const TextStyle(
                color: Color.fromARGB(255, 255, 255, 255),
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(data['question'] as String, style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),),
                    const SizedBox(height: 5,),
                    Text('Correct Asnwer', style: TextStyle(color: Colors.lightGreenAccent),),
                    Text(data['correct_answer'] as String, style: const TextStyle(
                      color: Color.fromARGB(255, 255, 255, 255),
                      fontWeight: FontWeight.bold,
                    ),),
                    const SizedBox(height: 5,),
                    Text('Your Asnwer', style: TextStyle(color: const Color.fromARGB(255, 233, 35, 84)),),
                    Text(data['player_answer'] as String, style: const TextStyle(
                      color: Color.fromARGB(255, 255, 255, 255),
                      fontWeight: FontWeight.bold,
                    ),),
                    const SizedBox(height: 15,)
                  ],
                ),
              )
            ],
            );
          }).toList(),
        ),
      ),
    );
  }
}
