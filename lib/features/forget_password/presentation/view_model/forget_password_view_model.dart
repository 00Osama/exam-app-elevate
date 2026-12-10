import 'package:exam_app_elevate/Config/base_response/base_response.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/features/forget_password/domain/use_cases/forget_password_use_case.dart';
import 'package:exam_app_elevate/features/forget_password/domain/use_cases/reset_password_use_case.dart';
import 'package:exam_app_elevate/features/forget_password/domain/use_cases/verify_otp_use_case.dart';
import 'package:exam_app_elevate/features/forget_password/presentation/view_model/forget_password_intent.dart';
import 'package:exam_app_elevate/features/forget_password/presentation/view_model/forget_password_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ForgetPasswordViewModel extends Cubit<ForgetPasswordState> {
  ForgetPasswordViewModel(
    this._sendEmailUseCase,
    this._verifyOtpUseCase,
    this._resetPasswordUseCase,
  ) : super(ForgetPasswordState());

  final ForgetPasswordUseCase _sendEmailUseCase;
  final VerifyOtpUseCase _verifyOtpUseCase;
  final ResetPasswordUseCase _resetPasswordUseCase;

  Future<void> handleIntent(ForgetPasswordIntent intent) async {
    switch (intent) {
      case SendResetPasswordEmailIntent():
        await _sendEmail(intent.email);

      case VerifyResetCodeIntent():
        await _verifyOTP(intent.code);

      case ResetPasswordIntent():
        await _resetPassword(intent.newPassword);
    }
  }

  Future<void> _sendEmail(String email) async {
    if (state.sendEmailState.isLoading) return;

    emit(
      state.copyWith(
        email: email.trim(),
        sendEmailState: state.sendEmailState.copyWith(
          isLoading: true,
          errMsg: null,
        ),
      ),
    );

    final response = await _sendEmailUseCase.sendEmail(email);

    switch (response) {
      case SuccessBaseResponse<void>():
        emit(
          state.copyWith(
            sendEmailState: state.sendEmailState.copyWith(
              isLoading: false,
              clearError: true,
            ),
          ),
        );

      case ErrorBaseResponse<void>():
        emit(
          state.copyWith(
            sendEmailState: state.sendEmailState.copyWith(
              isLoading: false,
              errMsg: response.errMessage,
            ),
          ),
        );
    }
  }

  Future<void> _verifyOTP(String code) async {
    if (state.verifyOtpState.isLoading) return;

    final otp = code.trim();

    if (otp.isEmpty) {
      emit(
        state.copyWith(
          verifyOtpState: state.verifyOtpState.copyWith(
            isLoading: false,
            errMsg: AppStrings.verificationCodeRequired,
          ),
        ),
      );
      return;
    }

    if (otp.length != 4) {
      emit(
        state.copyWith(
          verifyOtpState: state.verifyOtpState.copyWith(
            isLoading: false,
            errMsg: AppStrings.verificationCodeRequired,
          ),
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        verifyOtpState: state.verifyOtpState.copyWith(
          isLoading: true,
          errMsg: null,
        ),
      ),
    );

    final response = await _verifyOtpUseCase.verifyOtp(otp);

    switch (response) {
      case SuccessBaseResponse<void>():
        emit(
          state.copyWith(
            verifyOtpState: state.verifyOtpState.copyWith(
              isLoading: false,
              clearError: true,
            ),
          ),
        );

      case ErrorBaseResponse<void>():
        emit(
          state.copyWith(
            verifyOtpState: state.verifyOtpState.copyWith(
              isLoading: false,
              errMsg: response.errMessage,
            ),
          ),
        );
    }
  }

  Future<void> _resetPassword(String newPassword) async {
    if (state.resetPasswordState.isLoading) return;

    final email = state.email;
    if (email == null || email.isEmpty) return;

    emit(
      state.copyWith(
        resetPasswordState: state.resetPasswordState.copyWith(
          isLoading: true,
          errMsg: null,
        ),
      ),
    );

    final response = await _resetPasswordUseCase.resetPassword(
      email,
      newPassword,
    );

    switch (response) {
      case SuccessBaseResponse<void>():
        emit(
          state.copyWith(
            resetPasswordState: state.resetPasswordState.copyWith(
              isLoading: false,
              clearError: true,
            ),
          ),
        );

      case ErrorBaseResponse<void>():
        emit(
          state.copyWith(
            resetPasswordState: state.resetPasswordState.copyWith(
              isLoading: false,
              errMsg: response.errMessage,
            ),
          ),
        );
    }
  }
}
