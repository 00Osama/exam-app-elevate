sealed class ExamEvents {}

// Load the questions, then start the timer
class GetQuestionsEvent extends ExamEvents {
  final String examId;
  final int examTime;

  GetQuestionsEvent({required this.examId, required this.examTime});
}

// The user tapped an answer of the current question
class SelectAnswerEvent extends ExamEvents {
  final String answerKey;

  SelectAnswerEvent(this.answerKey);
}

class NextQuestionEvent extends ExamEvents {}

class PreviousQuestionEvent extends ExamEvents {}

// The user finished the exam or the time is over
class SubmitExamEvent extends ExamEvents {}
