// The types of questions the exam can have
enum QuestionType { singleChoice, multipleChoice }

extension QuestionTypeExtension on QuestionType {
  // True when the user can choose more than one answer
  bool get isMultipleChoice => this == QuestionType.multipleChoice;
}