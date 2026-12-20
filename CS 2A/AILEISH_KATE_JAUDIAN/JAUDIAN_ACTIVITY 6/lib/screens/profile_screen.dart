import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Widget infoRow(
      IconData icon,
      String title,
      String value,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Text(value),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Center(
            child: Text(
              "Aileish Kate Jaudian",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 20),

          Row(
            children: [
              CircleAvatar(
                radius: 50,
                backgroundImage:
                AssetImage('assets/images/profile.png'),
              ),
              const SizedBox(width: 20),

              const Expanded(
                child: Text(
                  "Aileish Kate Jaudian",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),

          const Text(
            "Personal Information",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const Divider(),

          infoRow(
            Icons.email,
            "EMAIL",
            "aileishkate.jaudian@wvsu.edu.ph",
          ),

          infoRow(
            Icons.school,
            "COURSE",
            "BSCS",
          ),

          infoRow(
            Icons.favorite,
            "HOBBIES",
            "Reading, Drawing",
          ),

          infoRow(
            Icons.location_on,
            "ADDRESS",
            "Iloilo City, Philippines",
          ),

          infoRow(
            Icons.cake,
            "AGE",
            "20",
          ),

          const SizedBox(height: 20),

          const Text(
            "My Biography",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const Divider(),

          const Text(
            "I'm a computer science student with knowledge in web development and software engineering. I love creating beautiful and functional websites that solve real-world problems.",
            textAlign: TextAlign.justify,
          ),
        ],
      ),
    );
  }
}