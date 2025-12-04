import 'dart:convert';
import 'package:http/http.dart' as http;
import 'config.dart';
import 'weather_info.dart';

class WeatherService {
  static const String _base = 'https://api.openweathermap.org/data/2.5/weather';

  static Future<WeatherInfo> fetchByCity(String city) async {
    final uri = Uri.parse(
      '$_base?q=${Uri.encodeComponent(city)}&appid=$openWeatherApiKey',
    );
    try {
      final resp = await http.get(uri).timeout(const Duration(seconds: 15));
      if (resp.statusCode != 200) {
        // Try to parse error message from body if present
        String message = 'HTTP ${resp.statusCode}';
        try {
          final body = jsonDecode(resp.body);
          if (body is Map && body['message'] != null) {
            message = '${message}: ${body['message']}';
          }
        } catch (_) {}
        throw Exception(message);
      }
      final data = jsonDecode(resp.body) as Map<String, dynamic>;
      return WeatherInfo.fromJson(data);
    } catch (e) {
      throw Exception('Không thể tải dữ liệu thời tiết: $e');
    }
  }

  static Future<WeatherInfo> fetchByCoords(double lat, double lon) async {
    final uri = Uri.parse('$_base?lat=$lat&lon=$lon&appid=$openWeatherApiKey');
    try {
      final resp = await http.get(uri).timeout(const Duration(seconds: 15));
      if (resp.statusCode != 200) {
        String message = 'HTTP ${resp.statusCode}';
        try {
          final body = jsonDecode(resp.body);
          if (body is Map && body['message'] != null) {
            message = '${message}: ${body['message']}';
          }
        } catch (_) {}
        throw Exception(message);
      }
      final data = jsonDecode(resp.body) as Map<String, dynamic>;
      return WeatherInfo.fromJson(data);
    } catch (e) {
      throw Exception('Không thể tải dữ liệu thời tiết: $e');
    }
  }
}
