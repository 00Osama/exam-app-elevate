import 'package:exam_app_elevate/core/models/meta_data.dart';
import 'package:exam_app_elevate/features/exam/data/models/subject_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'subject_response.g.dart';

@JsonSerializable()
class SubjectsResponse {
  final String? message;
  final MetadataModel? metadata;
  final List<SubjectModel>? subjects;

  const SubjectsResponse({this.message, this.metadata, this.subjects});

  factory SubjectsResponse.fromJson(Map<String, dynamic> json) =>
      _$SubjectsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SubjectsResponseToJson(this);
}