import 'dart:developer';

import 'package:exam_app_elevate/core/app_rotutes_manager.dart/app_routes.dart';
import 'package:exam_app_elevate/features/default_navigation_screen.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/check_result_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/exam_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/question_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entity/subject_entity.dart';
import 'package:exam_app_elevate/features/exam/presentation/view/exam_questions_view.dart';
import 'package:exam_app_elevate/features/exam/presentation/view/result_view.dart';
import 'package:exam_app_elevate/features/exam/presentation/view/score_view.dart';
import 'package:exam_app_elevate/features/exam/presentation/view/start_exam_view.dart';
import 'package:exam_app_elevate/features/exam/presentation/view/subjects_exams_view.dart';
import 'package:exam_app_elevate/features/forget_password/presentation/view_model/forget_password_view_model.dart';
import 'package:exam_app_elevate/features/home/home_view.dart';
import 'package:exam_app_elevate/features/auth/login/presentation/view/sign_in_view.dart';
import 'package:exam_app_elevate/features/auth/sign_up/presentation/view/sign_up_view.dart';
import 'package:exam_app_elevate/features/splash/spash_view.dart';
import 'package:exam_app_elevate/features/forget_password/presentation/views/reset_password_view.dart';
import 'package:exam_app_elevate/features/forget_password/presentation/views/forget_password_view.dart';
import 'package:exam_app_elevate/features/forget_password/presentation/views/verification_code_view.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

abstract class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    log('route: ${settings.name}', name: 'AppRouter');
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => const SplashView());
      case AppRoutes.signIn:
        return MaterialPageRoute(builder: (_) => const SignInView());
      case AppRoutes.signUp:
        return MaterialPageRoute(builder: (_) => const SignUpView());
      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const HomeView());
      case AppRoutes.forgetPassword:
        return MaterialPageRoute(builder: (_) => const ForgetPasswordView());
      case AppRoutes.verificationCode:
        return MaterialPageRoute(
          builder: (_) => VerificationCodeView(
            viewModel: settings.arguments as ForgetPasswordViewModel,
          ),
        );
      case AppRoutes.resetPassword:
        return MaterialPageRoute(
          builder: (_) => ResetPasswordView(
            viewModel: settings.arguments as ForgetPasswordViewModel,
          ),
        );
      case AppRoutes.subjectExams:
        // The subject sent from the explore screen
        final SubjectEntity subject = settings.arguments as SubjectEntity;
        return MaterialPageRoute(
          builder: (_) => SubjectExamsView(subject: subject),
        );
      case AppRoutes.startExam:
        // The subject name and the exam sent from the subject exams screen
        final args =
            settings.arguments as ({String subjectName, ExamEntity exam});
        return MaterialPageRoute(
          builder: (_) =>
              StartExamView(subjectName: args.subjectName, exam: args.exam),
        );
      case AppRoutes.exam:
        // The subject name and the exam sent from the start exam screen
        final args =
            settings.arguments as ({String subjectName, ExamEntity exam});
        return MaterialPageRoute(
          builder: (_) =>
              ExamView(subjectName: args.subjectName, exam: args.exam),
        );
          case AppRoutes.score:
        // The subject and exam to start again, the questions, and the result
        final args =
            settings.arguments
                as ({
                  String subjectName,
                  ExamEntity exam,
                  List<QuestionEntity> questions,
                  CheckResultEntity result,
                });
        return MaterialPageRoute(
          builder: (_) => ScoreView(
            subjectName: args.subjectName,
            exam: args.exam,
            questions: args.questions,
            result: args.result,
          ),
        );
      case AppRoutes.results:
        // The questions for the answers text, and the result for the colors
        final args =
            settings.arguments
                as ({List<QuestionEntity> questions, CheckResultEntity result});
        return MaterialPageRoute(
          builder: (_) =>
              RestultsView(questions: args.questions, result: args.result),
        );
      default:
        return MaterialPageRoute(builder: (_) => const DefaultView());
    }
  }
}
