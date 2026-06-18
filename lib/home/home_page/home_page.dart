import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:weather_application/home/loading/loading_screen.dart';
import 'package:weather_application/model/weather_model.dart';
import 'package:weather_application/services/weather_service.dart';
import 'dart:async';

class CurrentTimeWidget extends StatefulWidget {
  const CurrentTimeWidget({super.key});

  @override
  State<CurrentTimeWidget> createState() => _CurrentTimeWidgetState();
}

class _CurrentTimeWidgetState extends State<CurrentTimeWidget> {
  late String _currentTime;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _updateTime();
    _timer = Timer.periodic(Duration(seconds: 1), (_) => _updateTime());
  }

  void _updateTime() {
    setState(() {
      final now = DateTime.now();
      final hour = now.hour % 12 == 0 ? 12 : now.hour % 12;
      final minute = now.minute.toString().padLeft(2, '0');
      final period = now.hour >= 12 ? 'PM' : 'AM';
      _currentTime = '$hour:$minute $period';
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      _currentTime,
      style: TextStyle(
        color: Color(0xFF9A9A9A),
        fontSize: 15,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _weatherService = WeatherService();
  final _controller = TextEditingController(text: 'Bishkek');
  WeatherModel? _weather;
  bool _isLoading = false;
  String? _error;

  Future<void> _loadWeather() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final weather = await _weatherService.getCurrentWeather(_controller.text);
      setState(() => _weather = weather);
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    _loadWeather();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              //поиск города
              Container(
                height: 48,
                padding: const EdgeInsets.only(left: 16),
                decoration: BoxDecoration(
                  color: Color(0xFFFDFCFC),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: TextField(
                  controller: _controller,
                  style: Theme.of(context).textTheme.bodyMedium,
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(vertical: 14),
                    hintText: 'Search Location',
                    hintStyle: TextStyle(
                      color: Color(0xFFC4C4C4),
                      fontWeight: FontWeight.bold,
                    ),
                    border: InputBorder.none,
                    suffixIcon: Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: IconButton(
                        icon: Icon(Icons.search, color: Color(0xFFC4C4C4)),
                        onPressed: _loadWeather,
                      ),
                    ),
                  ),
                  onSubmitted: (_) => _loadWeather(),
                ),
              ),
              if (_isLoading)
                //загрузка
                const LoadingScreen()
              else if (_error != null)
                //город не найден
                Center(
                  child: Text(
                    'Nothing founding',
                    style: const TextStyle(
                      color: Color(0xFFC4C4C4),
                      fontSize: 15,
                      letterSpacing: 4,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                )
              else if (_weather != null) ...[
                const SizedBox(height: 18),
                //иконка погода, название города
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.network(
                          _weather!.conditionIcon,
                          width: 30,
                          height: 30,
                        ),
                        Expanded(
                          child: Text(
                            _weather!.city,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600,
                              fontSize: 44,
                            ),
                          ),
                        ),
                        SvgPicture.asset('assets/arrow.svg'),
                      ],
                    ),
                  ),
                ),
                Spacer(),
                //темпиратура
                Center(
                  child: Text(
                    '${_weather!.tempC}°C',
                    style: GoogleFonts.poppins(
                      fontSize: 70,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF2C2C2C),
                    ),
                  ),
                ),
                Spacer(),
                //детали
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                  decoration: BoxDecoration(
                    color: Color(0xFFFDFCFC),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            'TIME',
                            style: TextStyle(
                              color: Color(0xFFC4C4C4),
                              fontSize: 12,
                              height: 2.2,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          CurrentTimeWidget(),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            'FEELS LIKE',
                            style: TextStyle(
                              color: Color(0xFFC4C4C4),
                              fontSize: 12,
                              height: 2.2,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            '${_weather!.feelsLikeC}°',
                            style: TextStyle(
                              color: Color(0xFF9A9A9A),
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            'HUMIDITY',
                            style: TextStyle(
                              color: Color(0xFFC4C4C4),
                              fontSize: 12,
                              height: 2.2,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            '${_weather!.humidity}%',
                            style: TextStyle(
                              color: Color(0xFF9A9A9A),
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            'WIND',
                            style: TextStyle(
                              color: Color(0xFFC4C4C4),
                              fontSize: 12,
                              height: 2.2,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            '${_weather!.windKph} kph',
                            style: TextStyle(
                              color: Color(0xFF9A9A9A),
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 11),
                //пока что вместо показа рассвета и заката стоит просто фотка
                Container(
                  width: double.infinity,
                  margin: EdgeInsets.only(bottom: 24),
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  decoration: BoxDecoration(
                    color: Color(0xFFFDFCFC),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'SUNRISE & SUNSET',
                        style: TextStyle(
                          color: Color(0xFFC4C4C4),
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 32),
                      Center(
                        child: SvgPicture.asset('assets/sunrise_sunset.svg'),
                      ),
                      const SizedBox(height: 16),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Length of day: ',
                              style: TextStyle(
                                color: Color(0xFF9A9A9A),
                                fontSize: 10,
                              ),
                            ),
                            TextSpan(
                              text: '13H 12M',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Remaining daylight: ',
                              style: TextStyle(
                                color: Color(0xFF9A9A9A),
                                fontSize: 10,
                              ),
                            ),
                            TextSpan(
                              text: '9H 22M',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
