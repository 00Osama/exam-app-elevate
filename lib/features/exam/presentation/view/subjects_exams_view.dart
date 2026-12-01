import 'package:exam_app_elevate/config/di/di.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/exam_cubit.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/exam_events.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/exam_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SubjectExamsView extends StatelessWidget {
  final String subjectId;

  const SubjectExamsView({super.key, required this.subjectId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ExamViewModel>(
      // Load the subject as soon as the screen opens
      create: (context) =>
          getIt<ExamViewModel>()..onEvent(GetSubjectsByIdEvent(subjectId)),
      child: Scaffold(
        appBar: AppBar(
          // Only the title rebuilds when the subject loads
          title: BlocBuilder<ExamViewModel, ExamState>(
            buildWhen: (previous, current) =>
                previous.subjectByIdState != current.subjectByIdState,
            builder: (context, state) {
              return Text(state.subjectByIdState.data?.name ?? '');
            },
          ),
        ),
        body: const SafeArea(
          // TODO: exams of this subject
          child: SizedBox(),
        ),
      ),
    );
  }
}