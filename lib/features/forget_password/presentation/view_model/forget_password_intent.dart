sealed class ForgetPasswordIntent {}

class SendResetPasswordEmailIntent extends ForgetPasswordIntent {
  SendResetPasswordEmailIntent(this.email);

  final String email;
}

class VerifyResetCodeIntent extends ForgetPasswordIntent {
  VerifyResetCodeIntent(this.code);

  final String code;
}

class ResetPasswordIntent extends ForgetPasswordIntent {
  ResetPasswordIntent(this.newPassword);

  final String newPassword;
}
