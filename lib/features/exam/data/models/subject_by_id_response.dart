import 'package:exam_app_elevate/features/exam/data/models/subject_model.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/subject_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'subject_by_id_response.g.dart';

@JsonSerializable()
class SubjectByIdResponse {
  final String? message;
  final SubjectModel? category;

  const SubjectByIdResponse({this.message, this.category});

  factory SubjectByIdResponse.fromJson(Map<String, dynamic> json) =>
      _$SubjectByIdResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SubjectByIdResponseToJson(this);

  // Returns an empty subject if the category is missing
  SubjectEntity toDomain() {
    return category?.toDomain() ??
        const SubjectEntity(id: '', name: '', icon: '');
  }
}