class WeatherModel {
  final String city;
  final String country;
  final double tempC;
  final double feelsLikeC;
  final String conditionText;
  final String conditionIcon;
  final int humidity;
  final double windKph;
  final String windDir;

  WeatherModel({
    required this.city,
    required this.country,
    required this.tempC,
    required this.feelsLikeC,
    required this.conditionText,
    required this.conditionIcon,
    required this.humidity,
    required this.windKph,
    required this.windDir,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      city: json['location']['name'],
      country: json['location']['country'],
      tempC: json['current']['temp_c'].toDouble(),
      feelsLikeC: json['current']['feelslike_c'].toDouble(),
      conditionText: json['current']['condition']['text'],
      conditionIcon: 'https:${json['current']['condition']['icon']}',
      humidity: json['current']['humidity'],
      windKph: json['current']['wind_kph'].toDouble(),
      windDir: json['current']['wind_dir'],
    );
  }
}