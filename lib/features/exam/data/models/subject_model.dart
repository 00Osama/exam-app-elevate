import 'package:exam_app_elevate/features/exam/domain/entity/subject_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'subject_model.g.dart';

@JsonSerializable()
class SubjectModel {
  @JsonKey(name: '_id')
  final String? id;
  final String? name;
  final String? icon;
  final String? createdAt;

  const SubjectModel({this.id, this.name, this.icon, this.createdAt});

  factory SubjectModel.fromJson(Map<String, dynamic> json) =>
      _$SubjectModelFromJson(json);

  Map<String, dynamic> toJson() => _$SubjectModelToJson(this);

   SubjectEntity toDomain() {
    return SubjectEntity(
      id: id ?? '',
      name: name ?? '',
      icon: icon ?? '',
    );
  }
}