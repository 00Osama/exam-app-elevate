import 'package:exam_app_elevate/core/models/meta_data.dart';
import 'package:exam_app_elevate/features/exam/data/models/exam_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'exams_on_subject_response.g.dart';

@JsonSerializable()
class ExamsOnSubjectResponse {
  final String? message;
  final MetadataModel? metadata;
  final List<ExamModel>? exams;

  const ExamsOnSubjectResponse({this.message, this.metadata, this.exams});

  factory ExamsOnSubjectResponse.fromJson(Map<String, dynamic> json) =>
      _$ExamsOnSubjectResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ExamsOnSubjectResponseToJson(this);
}