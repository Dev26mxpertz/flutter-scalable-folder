class Env {
  static const String baseUrl = String.fromEnvironment('BACKEND_URL', defaultValue: 'http://10.0.2.2:5000/api');
  // Or swap baseUrl for prod/dev easily here
}
