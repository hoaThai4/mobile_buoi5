class WeatherInfo {
  final String city;
  final double tempC;
  final int humidity;
  final String description;
  final String icon; // openweather icon code

  WeatherInfo({
    required this.city,
    required this.tempC,
    required this.humidity,
    required this.description,
    required this.icon,
  });

  factory WeatherInfo.fromJson(Map<String, dynamic> json) {
    final name = json['name'] ?? '';
    final main = json['main'] ?? {};
    final weather = (json['weather'] as List).isNotEmpty ? json['weather'][0] : {};
    final tempK = (main['temp'] ?? 0).toDouble();
    final tempC = tempK - 273.15;
    return WeatherInfo(
      city: name,
      tempC: tempC,
      humidity: (main['humidity'] ?? 0) as int,
      description: (weather['description'] ?? '') as String,
      icon: (weather['icon'] ?? '01d') as String,
    );
  }
}
