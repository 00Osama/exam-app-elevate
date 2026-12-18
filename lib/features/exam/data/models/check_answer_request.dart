import 'package:json_annotation/json_annotation.dart';

part 'check_answer_request.g.dart';

// One answer the user chose, sent to the check API
@JsonSerializable(createFactory: false)
class CheckAnswerRequest {
  final String questionId;

  // The key of the answer the user chose, for example "A4"
  final String correct;

  const CheckAnswerRequest({required this.questionId, required this.correct});

  Map<String, dynamic> toJson() => _$CheckAnswerRequestToJson(this);
}