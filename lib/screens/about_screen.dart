import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About Me')),

      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // Profile photo
              const CircleAvatar(
                radius: 65,
                backgroundImage: AssetImage('assets/profile.jpg'),
              ),

              const SizedBox(height: 20),

              const Text(
                'Tharu Imel',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              const Text(
                'Student ID: 2024591093',
                style: TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 30),

              const Divider(),

              const Text(
                'Recipe Explorer',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 12),

              const Text(
                'Recipe Explorer is a Flutter application '
                'that helps users discover recipes, search '
                'for meals, view cooking instructions, and '
                'save their favorite recipes.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 25),

              const Text(
                'Developed using Flutter and TheMealDB API',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
