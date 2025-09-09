import 'package:flutter/material.dart';

class PersonDetailsScreen extends StatelessWidget {
  final String imagePath;
  final List<Map<String, String>> details;

  const PersonDetailsScreen({
    Key? key,
    required this.imagePath,
    required this.details,
  }) : super(key: key);

  IconData _getIconForIndex(int index) {
    switch (index) {
      case 0:
        return Icons.person; // Name
      case 1:
        return Icons.fitness_center; // Experience
      case 2:
        return Icons.star; // Specialty / Certificates
      case 3:
        return Icons.school; // Certificates
      case 4:
        return Icons.people; // Trainees
      case 5:
        return Icons.emoji_events; // Achievements
      case 6:
        return Icons.assignment; // Training System
      case 7:
        return Icons.restaurant; // Nutrition
      case 8:
        return Icons.call; // Contact
      case 9:
        return Icons.location_on; // City
      case 10:
        return Icons.language; // Languages
      case 11:
        return Icons.videocam; // Online
      case 12:
        return Icons.sports_gymnastics; // Gym
      case 13:
        return Icons.info; // Bio
      default:
        return Icons.person;
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor, // background color
      appBar: AppBar(
        title: const Text(
          "Profile Details",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
        backgroundColor: Theme.of(context).primaryColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.share, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // صورة الشخص
            ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
              child: Image.asset(
                imagePath,
                height: screenHeight * 0.3,
                width: screenWidth,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 20),

            // تفاصيل
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: details.asMap().entries.map((entry) {
                  int index = entry.key;
                  Map<String, String> item = entry.value;

                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white, // Card color
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          _getIconForIndex(index),
                          color: Theme.of(context).primaryColor,
                          size: 28,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item["title"] ?? "",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).primaryColor,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                item["description"] ?? "",
                                style: const TextStyle(
                                  fontSize: 15,
                                  color: Colors.black87,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
