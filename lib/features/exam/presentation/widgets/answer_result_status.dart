// The three cases of an answer after the exam is checked
enum AnswerResultStatus {
  // The right answer of the question
  correct,

  // The answer the user chose, and it was wrong
  wrong,

  // Any other answer
  none,
}