import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:newcairo/widgets/person_details.dart';

class CustomSliderSection extends StatefulWidget {
  @override
  State<CustomSliderSection> createState() => _CustomSliderSectionState();
}

class _CustomSliderSectionState extends State<CustomSliderSection> {
  final PageController _controller = PageController();
  int _currentIndex = 0;
  Timer? _timer;

  final List<Map<String, String>> sliderData = [
    {
      "image": "assets/images/22.jpg",
      "title": "Head of scouting",
      "subtitle": "- Captain Simon Tahamata",
    },
    {
      "image": "assets/images/23.jpg",
      "title": "Women football coach",
      "subtitle": "- Captain Shana",
    },
    {
      "image": "assets/images/24.jpg",
      "title": "Netherlands national team player",
      "subtitle": "- Aaron Winter",
    },
  ];

  final List<List<Map<String, String>>> detailsList = [
    [
      {"title": "Name", "description": "Captain Simon Tahamata"},
      {"title": "Role", "description": "Head of Scouting"},
      {"title": "Experience", "description": "15 years in scouting top players"},
      {"title": "Achievements", "description": "Discovered 20+ international players"},
      {"title": "Bio", "description": "Expert in analyzing football talent worldwide."},
      {"title": "Phone", "description": "+31 612 345 678"},
    ],
    [
      {"title": "Name", "description": "Captain Shana"},
      {"title": "Role", "description": "Women Football Coach"},
      {"title": "Experience", "description": "10 years coaching women teams"},
      {"title": "Teams", "description": "Trained 5 national-level teams"},
      {"title": "Bio", "description": "Dedicated to empowering women through sports."},
      {"title": "Phone", "description": "+44 7911 123 456"},
    ],
    [
      {"title": "Name", "description": "Aaron Winter"},
      {"title": "Role", "description": "Former Netherlands National Player"},
      {"title": "Experience", "description": "20 years as a professional player"},
      {"title": "Clubs", "description": "Played for Ajax, Inter Milan, and Lazio"},
      {"title": "Bio", "description": "Legendary midfielder with strong tactical vision."},
      {"title": "Phone", "description": "+1 202 555 0147"},
    ],
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      if (_currentIndex < sliderData.length - 1) {
        _currentIndex++;
      } else {
        _currentIndex = 0;
      }

      _controller.animateToPage(
        _currentIndex,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _openDetails(BuildContext context, int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PersonDetailsScreen(
          imagePath: sliderData[index]["image"]!,
          details: detailsList[index],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.28,
      width: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/21.jpg"),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        color: Colors.black.withOpacity(0.4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 25),
              child: Text(
                "Quick & easy way to find a referee or coach or players",
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: PageView.builder(
                            controller: _controller,
                            itemCount: sliderData.length,
                            onPageChanged: (index) {
                              setState(() {
                                _currentIndex = index;
                              });
                            },
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: () => _openDetails(context, index),
                                child: Center(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(16),
                                    child: Image.asset(
                                      sliderData[index]["image"]!,
                                      width: 120,
                                      height: 120,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(sliderData.length, (index) {
                            return Container(
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              width: _currentIndex == index ? 12 : 8,
                              height: _currentIndex == index ? 12 : 8,
                              decoration: BoxDecoration(
                                color: _currentIndex == index
                                    ? Colors.orange
                                    : Colors.white,
                                shape: BoxShape.circle,
                              ),
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    flex: 3,
                    child: GestureDetector(
                      onTap: () => _openDetails(context, _currentIndex),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            sliderData[_currentIndex]["title"]!,
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            sliderData[_currentIndex]["subtitle"]!,
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}