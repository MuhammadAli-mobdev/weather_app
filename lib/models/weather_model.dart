class WeatherModel {
  final String cityName;
  final double maxTemp;
  final double minTemp;
  final double avgTemp;
  final double currentTemp;
  final DateTime lastUpdated;
  final String condition;
  final String iconUrl;

  WeatherModel(
      {required this.cityName,
      required this.maxTemp,
      required this.currentTemp,
      required this.minTemp,
      required this.avgTemp,
      required this.condition,
      required this.iconUrl,
      required this.lastUpdated});

  // ignore: strict_top_level_inference
  factory WeatherModel.fromJson(jsonData) {
    // String lastUpdated = jsonData['current']['last_updated'];
    // double currentTemp = jsonData['current']['temp_c'];
    // Map<String, dynamic> day = jsonData['forecast']['forecastday'][0]['day'];
    // double maxTemp = day['maxtemp_c'];
    // double minTemp = day['mintemp_c'];
    // double avgTemp = day['avgtemp_c'];
    // String condition = day['condition']['text'];
    // String iconUrl = day['condition']['icon'];

    return WeatherModel(
        cityName: jsonData['location']['name'],
        maxTemp: jsonData['forecast']['forecastday'][0]['day']['maxtemp_c'],
        currentTemp: jsonData['current']['temp_c'],
        minTemp: jsonData['forecast']['forecastday'][0]['day']['mintemp_c'],
        avgTemp: jsonData['forecast']['forecastday'][0]['day']['avgtemp_c'],
        condition: jsonData['forecast']['forecastday'][0]['day']['condition']
            ['text'],
        iconUrl: jsonData['forecast']['forecastday'][0]['day']['condition']
            ['icon'],
        lastUpdated: DateTime.parse(jsonData['current']['last_updated']));
  }
}
