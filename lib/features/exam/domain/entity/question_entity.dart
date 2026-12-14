import 'package:equatable/equatable.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/answer_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/question_type.dart';

class QuestionEntity extends Equatable {
  final String id;
  final String question;
  final List<AnswerEntity> answers;
  final QuestionType type;

  const QuestionEntity({
    required this.id,
    required this.question,
    required this.answers,
    required this.type,
  });

  @override
  List<Object?> get props => [id, question, answers, type];
}