class ApiConstants {
  static const String baseUrl = 'http://192.168.1.9:8000/api/';
  static const String register = '${baseUrl}register';
  static const String login = '${baseUrl}login';
  static const String startse = '${baseUrl}start_session';
  static const String stopse = '${baseUrl}stop_session';
  static const String detect = '${baseUrl}detect';
  static const String statue = '${baseUrl}status';
  static const String sessionSummary = '${baseUrl}session_summary';
  static const String sessionsHistory = '${baseUrl}user_sessions';
  static const String sensitivity = '${baseUrl}set_sensitivity';
  static const String otpApi = '${baseUrl}verify-otp';
  static const String comtypes = '${baseUrl}complaints/dependencies';
  static const String submitCom = '${baseUrl}complaints/submit';
  static const String mycomps = '${baseUrl}getComplaints';
}
