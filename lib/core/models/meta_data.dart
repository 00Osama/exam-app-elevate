import 'package:json_annotation/json_annotation.dart';

part 'meta_data.g.dart';

// Pagination info returned with any list from the API
@JsonSerializable()
class MetadataModel {
  final int? currentPage;
  final int? numberOfPages;
  final int? limit;

  const MetadataModel({this.currentPage, this.numberOfPages, this.limit});

  factory MetadataModel.fromJson(Map<String, dynamic> json) =>
      _$MetadataModelFromJson(json);

  Map<String, dynamic> toJson() => _$MetadataModelToJson(this);
}