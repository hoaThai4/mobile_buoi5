import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'weather_service.dart';
import 'weather_info.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tin tức Thời tiết',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const WeatherHomeScreen(),
    );
  }
}

class WeatherHomeScreen extends StatefulWidget {
  const WeatherHomeScreen({super.key});

  @override
  State<WeatherHomeScreen> createState() => _WeatherHomeScreenState();
}

class _WeatherHomeScreenState extends State<WeatherHomeScreen> {
  final TextEditingController _cityCtrl = TextEditingController();
  Future<WeatherInfo?>? _future;
  bool _isLoadingPrefs = true;
  bool _showWeather = false;

  final Map<String, dynamic> _vietnameseCities = {
    'Hà Nội': {'query': 'Hanoi'},
    'TP Hồ Chí Minh': {'query': 'Ho Chi Minh'},
    'Nha Trang': {'query': 'Nha Trang'},
    'Huế': {'query': 'Hue'},
    'Hải Phòng': {'query': 'Haiphong'},
    'Cần Thơ': {'query': 'Can Tho'},
    'Quy Nhơn': {'query': 'Quy Nhon'},
    'Sapa': {'query': 'Sapa'},
    'Hạ Long': {'query': 'Ha Long'},
  };

  @override
  void initState() {
    super.initState();
    _loadLastCityAndFetch();
  }

  Future<void> _loadLastCityAndFetch() async {
    setState(() => _isLoadingPrefs = true);
    try {
      final prefs = await SharedPreferences.getInstance();
      final last = prefs.getString('last_city') ?? '';
      // Only auto-load if the saved city is one of our predefined Vietnamese cities
      final isPredefined = last.isNotEmpty &&
          (_vietnameseCities.containsKey(last) ||
              _vietnameseCities.values.any((v) => v['query'] == last));
      if (isPredefined) {
        _cityCtrl.text = last;
        // trigger a search for the saved city
        setState(() {
          _showWeather = true;
          _future = WeatherService.fetchByCity(last);
        });
      }
    } catch (_) {
      // ignore errors reading prefs
    } finally {
      if (mounted) setState(() => _isLoadingPrefs = false);
    }
  }

  Future<void> _search([String? city, double? lat, double? lon]) async {
    final searchCity = (city ?? _cityCtrl.text).trim();
    if (searchCity.isEmpty && (lat == null || lon == null)) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Nhập tên thành phố')));
      return;
    }
    setState(() {
      _showWeather = true;
      if (lat != null && lon != null) {
        _future = WeatherService.fetchByCoords(lat, lon);
      } else {
        _future = WeatherService.fetchByCity(searchCity);
      }
    });
    try {
      final prefs = await SharedPreferences.getInstance();
      final isPredefined = _vietnameseCities.containsKey(searchCity) ||
          _vietnameseCities.values.any((v) => v['query'] == searchCity);
      if (isPredefined) {
        await prefs.setString('last_city', searchCity);
      } else {
        // If user searched a foreign/non-predefined city, remove saved key
        // so it won't be auto-loaded on next startup
        await prefs.remove('last_city');
      }
    } catch (_) {}
  }

  void _resetSearch() {
    setState(() {
      _cityCtrl.clear();
      _future = null;
      _showWeather = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tin tức Thời tiết'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.blue.shade400,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue.shade300, Colors.blue.shade50],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _cityCtrl,
                      decoration: InputDecoration(
                        labelText: 'Nhập tên thành phố',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        prefixIcon: const Icon(
                          Icons.location_on,
                          color: Colors.blue,
                        ),
                      ),
                      onSubmitted: (_) => _search(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton.icon(
                    onPressed: _search,
                    icon: const Icon(Icons.search),
                    label: const Text('Xem'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade400,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: _isLoadingPrefs
                    ? const Center(child: CircularProgressIndicator())
                    : _showWeather
                        ? FutureBuilder<WeatherInfo?>(
                            future: _future,
                            builder: (context, snapshot) {
                              if (snapshot.connectionState ==
                                  ConnectionState.waiting) {
                                return const Center(
                                  child: CircularProgressIndicator(),
                                );
                              } else if (snapshot.hasError) {
                                return Column(
                                  children: [
                                    _ErrorView(
                                        error: snapshot.error.toString()),
                                    const SizedBox(height: 12),
                                    ElevatedButton.icon(
                                      onPressed: _resetSearch,
                                      icon: const Icon(Icons.arrow_back),
                                      label: const Text('Quay lại'),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.red.shade400,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              } else if (!snapshot.hasData) {
                                return Center(
                                  child: ElevatedButton.icon(
                                    onPressed: _resetSearch,
                                    icon: const Icon(Icons.arrow_back),
                                    label: const Text('Quay lại'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.red.shade400,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                  ),
                                );
                              } else {
                                final w = snapshot.data!;
                                return Stack(
                                  children: [
                                    SingleChildScrollView(
                                      child: Column(
                                        children: [
                                          const SizedBox(height: 60),
                                          _WeatherView(info: w),
                                        ],
                                      ),
                                    ),
                                    Positioned(
                                      top: 0,
                                      left: 0,
                                      right: 0,
                                      child: ElevatedButton.icon(
                                        onPressed: _resetSearch,
                                        icon: const Icon(Icons.arrow_back),
                                        label: const Text('Quay lại'),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.red.shade400,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              }
                            },
                          )
                        : SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Padding(
                                  padding: EdgeInsets.only(left: 4, bottom: 12),
                                  child: Text(
                                    'Các thành phố nổi tiếng',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                GridView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    childAspectRatio: 1.5,
                                    crossAxisSpacing: 12,
                                    mainAxisSpacing: 12,
                                  ),
                                  itemCount: _vietnameseCities.length,
                                  itemBuilder: (context, index) {
                                    final cityName =
                                        _vietnameseCities.keys.toList()[index];
                                    final cityData = _vietnameseCities[cityName]
                                        as Map<String, dynamic>;
                                    return _CityCard(
                                      city: cityName,
                                      onTap: () {
                                        _cityCtrl.text = cityName;
                                        if (cityData.containsKey('lat') &&
                                            cityData.containsKey('lon')) {
                                          _search(
                                            cityName,
                                            cityData['lat'],
                                            cityData['lon'],
                                          );
                                        } else {
                                          _search(cityData['query']);
                                        }
                                      },
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String error;
  const _ErrorView({required this.error});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error_outline, size: 48),
          const SizedBox(height: 8),
          Text('Có lỗi xảy ra:\n$error', textAlign: TextAlign.center),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Chi tiết lỗi'),
                  content: Text(error),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text('Đóng'),
                    ),
                  ],
                ),
              );
            },
            child: const Text('Xem chi tiết'),
          ),
        ],
      ),
    );
  }
}

class _WeatherView extends StatelessWidget {
  final WeatherInfo info;
  const _WeatherView({required this.info});

  @override
  Widget build(BuildContext context) {
    final iconUrl = 'https://openweathermap.org/img/wn/${info.icon}@2x.png';
    return Card(
      margin: const EdgeInsets.only(top: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Image.network(iconUrl, width: 72, height: 72),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      info.city,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Text(info.description),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _Metric(
                  label: 'Nhiệt độ',
                  value: '${info.tempC.toStringAsFixed(1)}°C',
                ),
                _Metric(label: 'Độ ẩm', value: '${info.humidity}%'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  final String label;
  final String value;
  const _Metric({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(
            context,
          ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(label),
      ],
    );
  }
}

class _CityCard extends StatelessWidget {
  final String city;
  final VoidCallback onTap;

  const _CityCard({required this.city, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.blue.shade300, Colors.blue.shade600],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.location_city, size: 32, color: Colors.white),
              const SizedBox(height: 8),
              Text(
                city,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
