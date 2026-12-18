import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/check_result_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/question_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/question_result_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/question_type.dart';
import 'package:exam_app_elevate/features/exam/presentation/widgets/answer_result_status.dart';
import 'package:exam_app_elevate/features/exam/presentation/widgets/answer_result_tile.dart';
import 'package:flutter/material.dart';

class RestultsView extends StatelessWidget {
  final List<QuestionEntity> questions;
  final CheckResultEntity result;

  const RestultsView({
    super.key,
    required this.questions,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    // The result of every answered question, by question id
    final Map<String, QuestionResultEntity> resultsById = result.questionsById;

    // Unanswered questions are not sent to the API, so they have no result
    final List<QuestionEntity> answeredQuestions = questions
        .where((question) => resultsById.containsKey(question.id))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.answers)),
      body: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: answeredQuestions.length,
          separatorBuilder: (context, index) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            final QuestionEntity question = answeredQuestions[index];

            // Safe, the questions are filtered by the result keys above
            final QuestionResultEntity questionResult =
                resultsById[question.id]!;

            return Card(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      question.question,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    for (final answer in question.answers)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: AnswerResultTile(
                          text: answer.text,
                          isMultipleChoice: question.type.isMultipleChoice,
                          // Green if it is one of the right answers, red if the
                          // user chose it and it is wrong, normal for the rest
                          status:
                              questionResult.correctAnswers.contains(answer.key)
                              ? AnswerResultStatus.correct
                              : questionResult.incorrectAnswers.contains(
                                  answer.key,
                                )
                              ? AnswerResultStatus.wrong
                              : AnswerResultStatus.none,
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
