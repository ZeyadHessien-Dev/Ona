import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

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
        return Icons.star; // Specialty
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
        return Icons.call; // Phone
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

  Future<void> _makePhoneCall(String number) async {
    final Uri launchUri = Uri(scheme: 'tel', path: number);
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      throw "Could not launch $number";
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;

    final phoneNumberItem = details.firstWhere(
          (e) => (e["title"] ?? "").toLowerCase() == "phone",
      orElse: () => {"description": ""},
    );
    final phoneNumber = phoneNumberItem["description"]!;

    final trainerName = details
        .firstWhere(
          (e) => (e["title"] ?? "").toLowerCase() == "name",
      orElse: () => {"description": ""},
    )["description"]!;



    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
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
          // IconButton(
          //   icon: const Icon(Icons.share, color: Colors.white),
          //   onPressed: () {},
          // ),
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

                  final title = item["title"] ?? "";
                  final description = item["description"] ?? "";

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
                      crossAxisAlignment: CrossAxisAlignment.center,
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
                                title,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).primaryColor,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                description,
                                style: const TextStyle(
                                  fontSize: 15,
                                  color: Colors.black87,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (title.toLowerCase() == "phone") ...[
                          // IconButton(
                          //   icon: const Icon(Icons.call, color: Colors.green),
                          //   onPressed: () => _makePhoneCall(description),
                          // ),
                          IconButton(
                            icon: const Icon(Icons.chat, color: Colors.blue),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => ChatScreen(
                                    trainerName: trainerName,
                                    trainerImage: imagePath,
                                  ),
                                ),
                              );
                            },
                          ),
                        ]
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

// شاشة الشات
class ChatScreen extends StatefulWidget {
  final String trainerName;
  final String trainerImage;

  const ChatScreen({
    Key? key,
    required this.trainerName,
    required this.trainerImage,
  }) : super(key: key);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<String> _messages = [];

  void _sendMessage() {
    if (_controller.text.trim().isNotEmpty) {
      setState(() {
        _messages.add(_controller.text.trim());
      });
      _controller.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(backgroundImage: AssetImage(widget.trainerImage)),
            const SizedBox(width: 10),
            Text(widget.trainerName),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) => Align(
                alignment: Alignment.centerRight,
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blueAccent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    _messages[index],
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: "Type a message...",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.blueAccent),
                  onPressed: _sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
