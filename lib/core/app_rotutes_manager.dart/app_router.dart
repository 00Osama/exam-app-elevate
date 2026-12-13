import 'package:exam_app_elevate/core/app_rotutes_manager.dart/app_routes.dart';
import 'package:exam_app_elevate/features/default_navigation_screen.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/exam_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/subject_entity.dart';
import 'package:exam_app_elevate/features/exam/presentation/view/exam_questions_view.dart';
import 'package:exam_app_elevate/features/exam/presentation/view/start_exam_view.dart';
import 'package:exam_app_elevate/features/exam/presentation/view/subjects_exams_view.dart';
import 'package:exam_app_elevate/features/home/home_view.dart';
import 'package:exam_app_elevate/features/auth/login/presentation/view/sign_in_view.dart';
import 'package:exam_app_elevate/features/auth/sign_up/presentation/view/sign_up_view.dart';
import 'package:exam_app_elevate/features/splash/spash_view.dart';
import 'package:flutter/material.dart';

abstract class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => const SplashView());
      case AppRoutes.signIn:
        return MaterialPageRoute(builder: (_) => const SignInView());
      case AppRoutes.signUp:
        return MaterialPageRoute(builder: (_) => const SignUpView());
      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const HomeView());
      case AppRoutes.subjectExams:
        final SubjectEntity subject = settings.arguments as SubjectEntity;
        return MaterialPageRoute(
          builder: (_) => SubjectExamsView(subject: subject),
        );
      case AppRoutes.startExam:
        final args =
            settings.arguments as ({String subjectName, ExamEntity exam});
        return MaterialPageRoute(
          builder: (_) =>
              // The subject name and the exam sent from the subject exams screen
              StartExamView(subjectName: args.subjectName, exam: args.exam),
        );
      case AppRoutes.exam:
        final ExamEntity exam = settings.arguments as ExamEntity;
        return MaterialPageRoute(builder: (_) => ExamView(exam: exam));
      default:
        return MaterialPageRoute(builder: (_) => const DefaultView());
    }
  }
}
