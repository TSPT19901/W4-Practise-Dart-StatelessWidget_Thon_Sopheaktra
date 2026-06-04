import 'package:flutter/material.dart';

enum Weather {
  cloudy(
    title: 'Phnom Penh',
    min: 'Min 10.0°C',
    max: 'Max 30.0°C',
    current: '12.2°C',
    imagePath: 'assets/assets/ex4/cloudy.png',
  ),
  suuny(
    title: 'Rome',
    min: 'Min 10.0°C',
    max: 'Max 40.0°C',
    current: '45.2°C',
    imagePath: 'assets/assets/ex4/sunny.png',
  ),
  sunnyCloudy(
    title: "Paris",
    min: 'Min 10.0°C',
    max: 'Max 40.0°C',
    current: '22.2°C',
    imagePath: 'assets/assets/ex4/sunnyCloudy.png',
  ),
  veryCloudy(
    title: 'Toulouse',
    min: 'Min 10.0°C',
    max: 'Max 40.0°C',
    current: '45.2°C',
    imagePath: 'assets/assets/ex4/veryCloudy.png',
  );

  const Weather({
    required this.imagePath,
    required this.title,
    required this.min,
    required this.max,
    required this.current,
  });
  final String title;
  final String min;
  final String max;
  final String imagePath;
  final String current;
}

class WeatherCard extends StatelessWidget {
  final Weather weather;
  final Color start;
  final Color end;
  const WeatherCard({
    super.key,
    required this.weather,
    required this.start,
    required this.end,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(10),
      child: PhysicalModel(
        color: start, 
        elevation: 5, 
        borderRadius: BorderRadius.circular(20),
        shadowColor: Colors.black45,
        child: Column(
          children: [
            SizedBox(height: 20),
            Row(
              children: [
                SizedBox(width: 10),
                CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage(weather.imagePath),
                ),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      weather.title,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      weather.min,
                      style: TextStyle(
                        color: const Color.fromARGB(255, 225, 222, 222),
                      ),
                    ),
                    Text(
                      weather.max,
                      style: TextStyle(
                        color: const Color.fromARGB(255, 225, 222, 222),
                      ),
                    ),
                  ],
                ),
                Expanded(
                  child: Text(weather.current, textAlign: TextAlign.right , style: TextStyle(fontWeight: FontWeight.bold , fontSize: 18 , color: Colors.white),),
                ),
                SizedBox(width: 20),
              ],
            ),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        body: Center(
          child: Container(
            width: 600,
            height: 1200,
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  height: 50,
                  color: Colors.lightBlueAccent,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,

                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 30,
                            height: 3,
                            color: Colors.white,
                            margin: EdgeInsets.all(2),
                          ),
                          Container(
                            width: 30,
                            height: 3,
                            color: Colors.white,
                            margin: EdgeInsets.all(2),
                          ),
                          Container(
                            width: 30,
                            height: 3,
                            color: Colors.white,
                            margin: EdgeInsets.all(2),
                          ),
                        ],
                      ),
                      SizedBox(width: 10),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                Expanded(
                  child: Container(
                    color: const Color.fromARGB(255, 255, 255, 255),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        WeatherCard(
                          weather: Weather.cloudy,
                          start: Colors.purple.shade200,
                          end: Colors.purple.shade300,
                        ),
                        WeatherCard(
                          weather: Weather.suuny,
                          start: Colors.green.shade300,
                          end: Colors.green.shade200,
                        ),
                        WeatherCard(
                          weather: Weather.sunnyCloudy,
                          start: Colors.pink.shade200,
                          end: Colors.pink.shade300,
                        ),
                        WeatherCard(
                          weather: Weather.veryCloudy,
                          start: Colors.orange.shade300,
                          end: Colors.orange.shade200,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
