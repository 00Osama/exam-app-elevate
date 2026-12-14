import 'package:equatable/equatable.dart';

class AnswerEntity extends Equatable {
  final String text;
  final String key;

  const AnswerEntity({required this.text, required this.key});

  @override
  List<Object?> get props => [text, key];
}