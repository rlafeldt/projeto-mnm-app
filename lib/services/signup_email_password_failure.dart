class SignUpWithEmailPasswordFailure implements Exception {
  final String message;

  const SignUpWithEmailPasswordFailure(
      {this.message = 'An Unknown error occurred'});

  factory SignUpWithEmailPasswordFailure.code(String code) {
    switch (code) {
      case 'email-already-in-use':
        return const SignUpWithEmailPasswordFailure(
            message: 'Email already in use');
      case 'invalid-email':
        return const SignUpWithEmailPasswordFailure(message: 'Invalid email');
      case 'operation-not-allowed':
        return const SignUpWithEmailPasswordFailure(
            message: 'Operation not allowed');
      case 'permission-denied':
        return const SignUpWithEmailPasswordFailure(
            message: 'Operation not allowed');
      case 'weak-password':
        return const SignUpWithEmailPasswordFailure(
            message: 'Please enter a stronger password');
      case 'user-disabled':
        return const SignUpWithEmailPasswordFailure(
            message:
                'This user has been disabled. Please contact support for help');
      case 'Error: [cloud_firestore/permission-denied] The caller does not have permission to execute the specified operation.':
        return const SignUpWithEmailPasswordFailure(
            message: 'Logout Error. Restart the app please.');
      default:
        return const SignUpWithEmailPasswordFailure();
    }
  }
}
