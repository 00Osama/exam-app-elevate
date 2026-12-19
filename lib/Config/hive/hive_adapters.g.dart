// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_adapters.dart';

// **************************************************************************
// AdaptersGenerator
// **************************************************************************

class SavedExamResultLocalModelAdapter
    extends TypeAdapter<SavedExamResultLocalModel> {
  @override
  final typeId = 0;

  @override
  SavedExamResultLocalModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SavedExamResultLocalModel(
      examId: fields[0] as String,
      examTitle: fields[1] as String,
      subjectName: fields[2] as String,
      duration: (fields[3] as num).toInt(),
      numberOfQuestions: (fields[4] as num).toInt(),
      takenMinutes: (fields[5] as num).toInt(),
      questions: (fields[6] as List).cast<QuestionLocalModel>(),
      result: fields[7] as CheckResultLocalModel,
    );
  }

  @override
  void write(BinaryWriter writer, SavedExamResultLocalModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.examId)
      ..writeByte(1)
      ..write(obj.examTitle)
      ..writeByte(2)
      ..write(obj.subjectName)
      ..writeByte(3)
      ..write(obj.duration)
      ..writeByte(4)
      ..write(obj.numberOfQuestions)
      ..writeByte(5)
      ..write(obj.takenMinutes)
      ..writeByte(6)
      ..write(obj.questions)
      ..writeByte(7)
      ..write(obj.result);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SavedExamResultLocalModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class QuestionLocalModelAdapter extends TypeAdapter<QuestionLocalModel> {
  @override
  final typeId = 1;

  @override
  QuestionLocalModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return QuestionLocalModel(
      id: fields[0] as String,
      question: fields[1] as String,
      answers: (fields[2] as List).cast<AnswerLocalModel>(),
      type: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, QuestionLocalModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.question)
      ..writeByte(2)
      ..write(obj.answers)
      ..writeByte(3)
      ..write(obj.type);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuestionLocalModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class AnswerLocalModelAdapter extends TypeAdapter<AnswerLocalModel> {
  @override
  final typeId = 2;

  @override
  AnswerLocalModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AnswerLocalModel(
      text: fields[0] as String,
      key: fields[1] as String,
    );
  }

  @override
  void write(BinaryWriter writer, AnswerLocalModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.text)
      ..writeByte(1)
      ..write(obj.key);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AnswerLocalModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CheckResultLocalModelAdapter extends TypeAdapter<CheckResultLocalModel> {
  @override
  final typeId = 3;

  @override
  CheckResultLocalModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CheckResultLocalModel(
      correct: (fields[0] as num).toInt(),
      wrong: (fields[1] as num).toInt(),
      percentage: (fields[2] as num).toInt(),
      wrongQuestions: (fields[3] as List).cast<QuestionResultLocalModel>(),
      correctQuestions: (fields[4] as List).cast<QuestionResultLocalModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, CheckResultLocalModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.correct)
      ..writeByte(1)
      ..write(obj.wrong)
      ..writeByte(2)
      ..write(obj.percentage)
      ..writeByte(3)
      ..write(obj.wrongQuestions)
      ..writeByte(4)
      ..write(obj.correctQuestions);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CheckResultLocalModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class QuestionResultLocalModelAdapter
    extends TypeAdapter<QuestionResultLocalModel> {
  @override
  final typeId = 4;

  @override
  QuestionResultLocalModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return QuestionResultLocalModel(
      questionId: fields[0] as String,
      question: fields[1] as String,
      correctAnswers: (fields[2] as List).cast<String>(),
      incorrectAnswers: (fields[3] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, QuestionResultLocalModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.questionId)
      ..writeByte(1)
      ..write(obj.question)
      ..writeByte(2)
      ..write(obj.correctAnswers)
      ..writeByte(3)
      ..write(obj.incorrectAnswers);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuestionResultLocalModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
