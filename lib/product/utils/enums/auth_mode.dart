/// Uygulamayı kimin kullandığı.
enum AuthMode {
  signedOut,
  guest,
  user;

  bool get isSignedOut => this == AuthMode.signedOut;
  bool get isUser => this == AuthMode.user;
}
