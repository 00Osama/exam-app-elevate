import 'package:exam_app_elevate/features/exam/domain/entity/subject_entity.dart';
import 'package:flutter/material.dart';


/// to be completed in the other branch 
class SubjectExamsView extends StatelessWidget {
  final SubjectEntity subject;

  const SubjectExamsView({super.key, required this.subject});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(subject.name)),
      body: const SafeArea(
        // TODO: exams of this subject
        child: SizedBox(),
      ),
    );
  }
}
