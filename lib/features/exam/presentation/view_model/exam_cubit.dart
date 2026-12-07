import 'package:exam_app_elevate/features/exam/presentation/view_model/exam_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ExamViewModel extends Cubit<ExamState> {

  ExamViewModel()
    : super(const ExamState());
 
  }
