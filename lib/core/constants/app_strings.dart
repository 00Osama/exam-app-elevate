abstract class AppStrings {
  // Sign in
  static const String login = 'Login';
  static const String email = 'Email';
  static const String enterYourEmail = 'Enter your email';
  static const String password = 'Password';
  static const String enterYourPassword = 'Enter your password';
  static const String rememberMe = 'Remember me';
  static const String forgetPassword = 'Forget password?';
  static const String dontHaveAccount = "Don't have an account? ";
  static const String signUp = 'Sign up';
  // Sign up
  static const String userName = 'User name';
  static const String enterYourUserName = 'Enter your user name';
  static const String firstName = 'First name';
  static const String enterFirstName = 'Enter first name';
  static const String lastName = 'Last name';
  static const String enterLastName = 'Enter last name';
  static const String enterPassword = 'Enter password';
  static const String confirmPassword = 'Confirm password';
  static const String phoneNumber = 'Phone number';
  static const String enterPhoneNumber = 'Enter phone number';
  static const String alreadyHaveAccount = 'Already have an account? ';
  static const String accountCreated = 'Account created successfully';

  // sign in Validation
  static const String emailRequired = 'Email is required';
  static const String emailNotValid = 'This Email is not valid';
  static const String passwordRequired = 'Password is required';
  // Sign up validation
  static const String usernameRequired = 'Username is required';
  static const String nameRequired = 'This field is required';
  static const String phoneRequired = 'Phone is required';
  static const String phoneNotValid = 'Phone number is not valid';
  static const String passwordsNotMatch = 'Passwords do not match';

  // Exam card
  static const String minutes = 'Minutes';
  static const String min = 'min.';
  static const String question = 'Question';
  static const String correctAnswersIn = 'corrected answers in';

  // Bottom navigation
  static const String explore = 'Explore';
  static const String result = 'Result';
  static const String profile = 'Profile';

// Error view
static const String retry = 'Retry';
// Empty view
static const String noDataFound = 'No data found';
static const String noSearchResults = 'No results found';
// Explore
static const String survey = 'Survey';
static const String search = 'Search';
static const String browseBySubject = 'Browse by subject';
// Start exam
static const String instructions = 'Instructions';
static const String start = 'Start';
static const List<String> examInstructions = [
  'Read each question carefully before you answer.',
  'You can not go to the next question before you answer the current one.',
  'The exam ends when the time is over.',
];
static const String bullet = '\u2022';

// Exam Questions
static const String exam = 'Exam';
static const String of = 'of';
static const String back = 'Back';
static const String next = 'Next';
static const String submit = 'Submit';
static const String timeOut = 'Time out !!';
static const String viewScore = 'View score';
  // Error view
  static const String retry = 'Retry';
  // Empty view
  static const String noDataFound = 'No data found';
  static const String noSearchResults = 'No results found';
  // Explore
  static const String survey = 'Survey';
  static const String search = 'Search';
  static const String browseBySubject = 'Browse by subject';
  // Start exam
  static const String instructions = 'Instructions';
  static const String start = 'Start';
  static const List<String> examInstructions = [
    'Read each question carefully before you answer.',
    'You can not go to the next question before you answer the current one.',
    'The exam ends when the time is over.',
  ];
  static const String bullet = '\u2022';

  // Forget password
  static const String passwordTitle = 'Password';
  static const String forgetPasswordTitle = 'Forget Password';
  static const String forgetPasswordDescription =
      'Please enter your email associated to your account';
  static const String continueButton = 'Continue';
  static const String resendCodeButton = 'Resend Code';
  static const String verificationCodeTitle = 'Verification Code';
  static const String verificationCodeDescription =
      'Please enter the verification code sent to your email';
  static const String verificationCodeRequired = 'Enter the 4-digit code';
  static const String verificationCodeLabel = 'Verification code';
  static const String resetPasswordTitle = 'Reset Password';
  static const String resetPasswordDescription =
      'Password must contain at least 6 characters, one uppercase letter, and one number';
  static const String newPassword = 'New Password';
  static const String confirmPasswordHint = 'Confirm your password';
  static const String resetPasswordValidation =
      'Password must contain 6 characters, uppercase letter and number';
  static const String resetPasswordSuccess = 'Password reset successfully';
  static const String invalidOTP = 'Invalid verification code';
  static const String passwordMustAtLeast =
      'Password must be at least 6 characters';
  static const String emailNotFound = 'Email not found';

  // data source behviour
  static const String test = 'test';
  static const String prod = 'prod';
}
