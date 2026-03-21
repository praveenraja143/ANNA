/// 🤖 A.N.N.A. App Constants
class AppConstants {
  // Server
  static const String serverBaseUrl = 'http://127.0.0.1:8000'; // Works for Windows/Web/ADB reverse
  static const String serverWsUrl = 'ws://127.0.0.1:8000/ws';
  
  // For real device on same WiFi, change to your PC's IP:
  // static const String serverBaseUrl = 'http://192.168.1.XXX:8000';

  // ANNA
  static const String annaName = 'A.N.N.A.';
  static const String annaFullName = 'Advanced Neural Network Assistant';
  static const String annaGreeting = 'Sollunga boss! 😎';
  
  // UI
  static const double defaultPadding = 16.0;
  static const double defaultRadius = 16.0;
  static const Duration animDuration = Duration(milliseconds: 300);
}
