import 'package:equatable/equatable.dart';
import 'package:exam_app_elevate/Config/base_state/base_state.dart';

class ForgetPasswordState extends Equatable {
  final String? email;
  final BaseState<void> sendEmailState;
  final BaseState<void> verifyOtpState;
  final BaseState<void> resetPasswordState;

  const ForgetPasswordState({
    this.email,
    this.sendEmailState = const BaseState<void>(),
    this.verifyOtpState = const BaseState<void>(),
    this.resetPasswordState = const BaseState<void>(),
  });

  ForgetPasswordState copyWith({
    String? email,
    BaseState<void>? sendEmailState,
    BaseState<void>? verifyOtpState,
    BaseState<void>? resetPasswordState,
  }) {
    return ForgetPasswordState(
      email: email ?? this.email,
      sendEmailState: sendEmailState ?? this.sendEmailState,
      verifyOtpState: verifyOtpState ?? this.verifyOtpState,
      resetPasswordState: resetPasswordState ?? this.resetPasswordState,
    );
  }

  @override
  List<Object?> get props => [
    email,
    sendEmailState,
    verifyOtpState,
    resetPasswordState,
  ];
}
