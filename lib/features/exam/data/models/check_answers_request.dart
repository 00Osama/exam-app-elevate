import 'package:exam_app_elevate/features/exam/data/models/check_answer_request.dart';
import 'package:json_annotation/json_annotation.dart';

part 'check_answers_request.g.dart';

// The body of the check API
// createFactory: false means no fromJson, because we only send this class
// explicitToJson: true calls toJson on every answer inside the list,
// without it the answers are put in the map as objects, not as JSON
@JsonSerializable(createFactory: false, explicitToJson: true)
class CheckAnswersRequest {
  final List<CheckAnswerRequest> answers;

  // The time the user took to answer
  final int time;

  const CheckAnswersRequest({required this.answers, required this.time});

  Map<String, dynamic> toJson() => _$CheckAnswersRequestToJson(this);
}