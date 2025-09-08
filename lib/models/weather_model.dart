class WeatherModel {
  final String name;
  final String text;
  final String updatedAt;
  final double temp;
  final double mxTemp;
  final double mnTemp;
  final String iconTemp;

  WeatherModel({
    required this.name,
    required this.updatedAt,
    required this.temp,
    required this.mxTemp,
    required this.mnTemp,
    required this.iconTemp,
    required this.text,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      name: json["location"]["name"],
      updatedAt: json["current"]["last_updated"],
      temp: (json["current"]["temp_c"] as num).toDouble(),
      iconTemp: "https:${json['current']['condition']['icon']}",
      text: json['current']['condition']['text'],
      mxTemp: (json['forecast']['forecastday'][0]['day']['maxtemp_c'] as num).toDouble(),
      mnTemp: (json['forecast']['forecastday'][0]['day']['mintemp_c'] as num).toDouble(),
    );
  }

}
