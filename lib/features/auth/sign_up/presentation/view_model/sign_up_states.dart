import 'package:equatable/equatable.dart';
import 'package:exam_app_elevate/Config/base_state/base_state.dart';
import 'package:exam_app_elevate/features/auth/entity/auth_entity.dart';

class SignUpState extends Equatable {
  final BaseState<AuthEntity> signUpState;
  final bool isFormValid;

  const SignUpState({
    this.signUpState = const BaseState(),
    this.isFormValid = false,
  });

  SignUpState copyWith({
    BaseState<AuthEntity>? signUpState,
    bool? isFormValid,
  }) {
    return SignUpState(
      signUpState: signUpState ?? this.signUpState,
      isFormValid: isFormValid ?? this.isFormValid,
    );
  }

  @override
  List<Object?> get props => [signUpState, isFormValid];
}
