import 'package:exam_app_elevate/features/exam/data/models/local_models/answer_local_model.dart';
import 'package:exam_app_elevate/features/exam/data/models/local_models/check_result_local_model.dart';
import 'package:exam_app_elevate/features/exam/data/models/local_models/question_local_model.dart';
import 'package:exam_app_elevate/features/exam/data/models/local_models/question_result_local_model.dart';
import 'package:exam_app_elevate/features/exam/data/models/local_models/saved_exam_result_local_model.dart';
import 'package:hive_ce/hive_ce.dart';

part 'hive_adapters.g.dart';

// Every class saved in Hive needs an adapter, the generator writes them all
// in hive_adapters.g.dart
// On save, Hive finds the adapter by the object type, to turn it into bytes
// On read, Hive finds the adapter by the saved typeId, to build the object
@GenerateAdapters([
  AdapterSpec<SavedExamResultLocalModel>(),
  AdapterSpec<QuestionLocalModel>(),
  AdapterSpec<AnswerLocalModel>(),
  AdapterSpec<CheckResultLocalModel>(),
  AdapterSpec<QuestionResultLocalModel>(),
])
// The annotation must be on some code, so we put it on this empty function
// ignore: unused_element
void _() {}