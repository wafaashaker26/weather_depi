import 'package:flutter/material.dart';
import 'package:weather_app/screens/weather_screen.dart';

class SearchScreen extends StatelessWidget {
  SearchScreen({super.key});

  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Search City")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            children: [
              TextField(
                controller: controller,
                decoration: const InputDecoration(
                  labelText: "Enter city name",
                  border: OutlineInputBorder(),

                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  final city = controller.text.trim();
                  if (city.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Please enter a city name")),
                    );
                    return;
                  }
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => WeatherScreen(city: city),
                    ),
                  );
                },
                child: const Text("Search"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
