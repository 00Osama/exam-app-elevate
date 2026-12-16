// Holds all the data needed to check the exam answers
class CheckAnswersParams {
  // The keys the user chose for each question, by question id
  final Map<String, List<String>> selectedAnswers;

  // The time the user took to answer
  final int time;

  const CheckAnswersParams({required this.selectedAnswers, required this.time});
}