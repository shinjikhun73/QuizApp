import '../models/quiz.dart'; // Imports Question and AnswerOption classes

final List<Question> questions = [

  Question(
    questionText: 'According to modern domestic physics, where does the other sock of a perfectly matched pair go after laundry?',
    answerOptions: [
      AnswerOption(answerText: 'It was hiding in the clean pile, perfectly folded.', isCorrect: false),
      AnswerOption(answerText: 'It enters a specialized dimensional rift located behind the dryer.', isCorrect: true),
      AnswerOption(answerText: 'It migrated to the neighbor\'s washing machine to find its true love.', isCorrect: false),
      AnswerOption(answerText: 'It dissolved due to high friction and static electricity.', isCorrect: false),
    ],
  ),

  
  Question(
    questionText: 'How long does a task that you confidently estimate will take "about five minutes" actually take?',
    answerOptions: [
      AnswerOption(answerText: 'Exactly five minutes, plus a brief 2-minute distraction.', isCorrect: false),
      AnswerOption(answerText: 'Anywhere from 45 minutes to "I\'ll finish that tomorrow."', isCorrect: true),
      AnswerOption(answerText: 'Ten minutes, maximum, if you don\'t check your phone.', isCorrect: false),
      AnswerOption(answerText: 'The exact amount of time the person waiting for you is willing to tolerate.', isCorrect: false),
    ],
  ),


  Question(
    questionText: 'What is the true Golden Rule of Password Security, as practiced by most people?',
    answerOptions: [
      AnswerOption(answerText: 'Use a unique 30-character alphanumeric string for every single account.', isCorrect: false),
      AnswerOption(answerText: 'Find one strong password and use a slight variation of it for everything.', isCorrect: true),
      AnswerOption(answerText: 'Write it down and tape it to the bottom of the keyboard.', isCorrect: false),
      AnswerOption(answerText: 'Simply use "Password123!" for critical accounts.', isCorrect: false),
    ],
  ),


  Question(
    questionText: 'You walk into a store needing only one specific item (milk). What is the guaranteed total number of items you will purchase?',
    answerOptions: [
      AnswerOption(answerText: 'Exactly one, if you use a self-checkout lane.', isCorrect: false),
      AnswerOption(answerText: 'At least ten, including three you didn\'t know you needed and a random plastic gadget.', isCorrect: true),
      AnswerOption(answerText: 'Zero, because you forgot the car keys.', isCorrect: false),
      AnswerOption(answerText: 'Two: the milk and a lottery ticket.', isCorrect: false),
    ],
  ),


  Question(
    questionText: 'In a crowded aisle at the grocery store, what is the most reliable path a human takes when trying to walk past you?',
    answerOptions: [
      AnswerOption(answerText: 'They predict your movement perfectly and glide around you.', isCorrect: false),
      AnswerOption(answerText: 'They choose a side, and you both instantly mirror that choice, resulting in an awkward side-step dance.', isCorrect: true),
      AnswerOption(answerText: 'They patiently wait for you to finish selecting produce.', isCorrect: false),
      AnswerOption(answerText: 'They use their cart to signal their intended trajectory like a semi-truck.', isCorrect: false),
    ],
  ),
];