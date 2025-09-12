import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class TrainerDetailsScreen extends StatelessWidget {
  final String imagePath;
  final List<Map<String, String>> details;

  const TrainerDetailsScreen({
    Key? key,
    required this.imagePath,
    required this.details,
  }) : super(key: key);

  IconData _getIcon(String title) {
    switch (title.toLowerCase()) {
      case "name":
        return Icons.person;
      case "experience":
        return Icons.timeline;
      case "specialization":
        return Icons.fitness_center;
      case "certificates":
        return Icons.card_membership;
      case "trainees":
        return Icons.group;
      case "achievements":
        return Icons.emoji_events;
      case "training system":
        return Icons.schedule;
      case "nutrition":
        return Icons.restaurant;
      case "phone":
        return Icons.phone;
      case "city":
        return Icons.location_on;
      case "languages":
        return Icons.language;
      case "payment":
        return Icons.payment;
      case "online":
        return Icons.laptop;
      case "gym":
        return Icons.sports_gymnastics;
      case "about":
        return Icons.info;
      default:
        return Icons.circle;
    }
  }

  Future<void> _makePhoneCall(String number) async {
    final Uri uri = Uri(scheme: "tel", path: number);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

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

    // Create a new list for details, excluding the phone number
    final otherDetails = details
        .where((item) => (item["title"] ?? "").toLowerCase() != "phone")
        .toList();

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              theme.primaryColor,
              theme.primaryColor.withOpacity(0.8),
              theme.primaryColor.withOpacity(0.6),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              AppBar(
                title: const Text(
                  "Trainer Details",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                backgroundColor: Colors.transparent,
                elevation: 0,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
                actions: [
                  IconButton(
                    icon: Image.asset(
                      'assets/images/logo.jpg',
                      height: 28,
                      width: 28,
                    ),
                    onPressed: () {},
                  ),
                ],
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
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
                      if (phoneNumber.isNotEmpty)
                        Container(
                          margin: const EdgeInsets.symmetric(
                              vertical: 8, horizontal: 16),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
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
                            children: [
                              Icon(Icons.phone,
                                  color: theme.primaryColor, size: 28),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  phoneNumber,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    color: Colors.black87,
                                  ),
                                ),
                              ),
                              // IconButton(
                              //   icon: const Icon(Icons.call,
                              //       color: Colors.green),
                              //   onPressed: () => _makePhoneCall(phoneNumber),
                              // ),
                              IconButton(
                                icon: const Icon(Icons.chat,
                                    color: Colors.blueAccent),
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
                            ],
                          ),
                        ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          children: otherDetails.map((item) {
                            String title = item["title"] ?? "";
                            String description = item["description"] ?? "";

                            return Container(
                              margin: const EdgeInsets.symmetric(vertical: 8),
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 8,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                                border: Border.all(
                                  color: theme.primaryColor.withOpacity(0.15),
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(
                                    _getIcon(title),
                                    color: theme.primaryColor,
                                    size: 28,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          title,
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: theme.primaryColor,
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}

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
  List<String> _messages = [];

  String get _chatKey => "chat_${widget.trainerName}";

  @override
  void initState() {
    super.initState();
    _loadMessages();
  }

  Future<void> _loadMessages() async {
    final prefs = await SharedPreferences.getInstance();
    final savedMessages = prefs.getStringList(_chatKey) ?? [];
    setState(() {
      _messages = savedMessages;
    });
  }

  Future<void> _sendMessage() async {
    if (_controller.text.trim().isEmpty) return;

    setState(() {
      _messages.add(_controller.text.trim());
    });

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_chatKey, _messages);

    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(
              backgroundImage: AssetImage(widget.trainerImage),
            ),
            const SizedBox(width: 10),
            Text(widget.trainerName),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 5),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.blueAccent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      msg,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                );
              },
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      decoration: const InputDecoration(
                        hintText: "اكتب رسالة...",
                        border: OutlineInputBorder(),
                      ),
                      onSubmitted: (_) => _sendMessage(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.send),
                    onPressed: _sendMessage,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
