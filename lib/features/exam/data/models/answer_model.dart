import 'package:exam_app_elevate/features/exam/domain/entity/answer_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'answer_model.g.dart';

@JsonSerializable()
class AnswerModel {
  final String? answer;
  final String? key;

  const AnswerModel({this.answer, this.key});

  factory AnswerModel.fromJson(Map<String, dynamic> json) =>
      _$AnswerModelFromJson(json);

  Map<String, dynamic> toJson() => _$AnswerModelToJson(this);

  AnswerEntity toDomain() {
    return AnswerEntity(text: answer ?? '', key: key ?? '');
  }
}