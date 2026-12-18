import 'package:exam_app_elevate/features/exam/domain/entity/answer_entity.dart';

class AnswerLocalModel {
  final String text;
  final String key;

  const AnswerLocalModel({required this.text, required this.key});

  // Entity to local model, used when saving
  factory AnswerLocalModel.fromEntity(AnswerEntity entity) {
    return AnswerLocalModel(text: entity.text, key: entity.key);
  }

  // Local model to entity, used when reading
  AnswerEntity toDomain() {
    return AnswerEntity(text: text, key: key);
  }
}