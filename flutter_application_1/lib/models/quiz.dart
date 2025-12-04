class AnswerOption {
final String answerText;
final bool isCorrect;

 AnswerOption({
required this.answerText,
 required this.isCorrect,
 });
  // Removed the getShuffledAnswers method from here
}

class Question {
 final String questionText;
 final List<AnswerOption> answerOptions;

 Question({
 required this.questionText,
 required this.answerOptions,
 });


 List<AnswerOption> getShuffledAnswers() {

 final shuffledList = List<AnswerOption>.of(answerOptions);

 
 shuffledList.shuffle();


return shuffledList;
}
}