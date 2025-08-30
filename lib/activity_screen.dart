import 'dart:async';

import 'package:flutter/material.dart';

class SportsHomePage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff112c49),
      appBar: AppBar(
        backgroundColor: const Color(0xff112c49),
        elevation: 0,
        title: Image.asset(
          "assets/images/logo22.png",
          height: 40,
        ),
        centerTitle: true,

        actions: [
          SizedBox(width: 12),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.3,
              child: CustomSlider(),
            ),
            StatsSection(),
            SizedBox(height: 20),
            HorizontalImages(),
            SizedBox(height: 20),
            CustomSliderSection(),
          ],
        ),
      ),
    );
  }
}

class CustomSlider extends StatefulWidget {

  @override
  State<CustomSlider> createState() => _CustomSliderState();
}

class _CustomSliderState extends State<CustomSlider> {
  final PageController _controller = PageController();
  int _currentIndex = 0;
  Timer? _timer; // عشان نمسك التايمر ونوقفه لما نحتاج

  final List<String> images = [
    "assets/images/1.jpg",
    "assets/images/2.jpg",
    "assets/images/3.jpg",
    "assets/images/4.jpg",
    "assets/images/5.jpg",
    "assets/images/6.jpg",
    "assets/images/7.jpg",
    "assets/images/8.jpg",
  ];

  final List<String> titles = [
    "Supplying any required sporting role",
    "players scouting, Evaluation & players Acquisition",
    "Training programs DeveLopment",
    "Medical Treating programms for players",
    "International Camps management",
    "(Technical /physical) players Development ",
    "Accommodation management (End to end travel planning)",
    "Providing transportation",
  ];

  @override
  void initState() {
    super.initState();

    // تايمر يقلب كل 3 ثواني
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_currentIndex < images.length - 1) {
        _controller.nextPage(
          duration: const Duration(milliseconds: 500),
          curve: Curves.ease,
        );
      } else {
        // لو وصلنا لآخر صورة نرجع لأول صورة
        _controller.jumpToPage(0);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel(); // نوقف التايمر لما الويدجت يتقفل
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // PageView
        PageView.builder(
          controller: _controller,
          itemCount: images.length,
          onPageChanged: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          itemBuilder: (context, index) {
            return Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(images[index]),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                color: Colors.black.withOpacity(0.4), // Dark overlay
                child: Center(
                  child: Text(
                    titles[index],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            );
          },
        ),

        // Dots Indicator
        Positioned(
          bottom: 16,
          left: 16,
          child: Row(
            children: List.generate(images.length, (index) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: _currentIndex == index ? Colors.orange : Colors.white,
                  shape: BoxShape.circle,
                ),
              );
            }),
          ),
        ),

        // Arrows
        Positioned(
          bottom: 8,
          right: 16,
          child: Row(
            children: [
              _ArrowButton(
                icon: Icons.arrow_back_ios,
                onTap: () {
                  if (_currentIndex > 0) {
                    _controller.previousPage(
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.ease,
                    );
                  }
                },
              ),
              const SizedBox(width: 40),
              _ArrowButton(
                icon: Icons.arrow_forward_ios,
                onTap: () {
                  if (_currentIndex < images.length - 1) {
                    _controller.nextPage(
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.ease,
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ArrowButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _ArrowButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 7.5, vertical: 10),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.grey.withOpacity(0.5),
        ),
        child: Icon(icon, color: Colors.white, size: 15),
      ),
    );
  }
}

class StatsSection extends StatelessWidget {

  final List<Map<String, String>> stats = const [
    {"number": "124", "label": "Coaches"},
    {"number": "203", "label": "Players"},
    {"number": "345", "label": "Consultant"},
    {"number": "1360", "label": "Events"},
    {"number": "15", "label": "Years"},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xff1a2240), // الخلفية الغامقة
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: stats.map((item) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                item["number"]!,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),

              // الخط الأزرق تحت الرقم
              Container(
                margin: const EdgeInsets.symmetric(vertical: 6),
                height: 2,
                width: 25,
                color: Colors.blueAccent,
              ),

              Text(
                item["label"]!,
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}

class HorizontalImages extends StatefulWidget {

  @override
  State<HorizontalImages> createState() => _HorizontalImagesState();
}

class _HorizontalImagesState extends State<HorizontalImages> {
  final PageController _pageController = PageController(viewportFraction: 0.8);
  int _currentIndex = 0;

  final List<String> images = [
    "assets/images/9.jpg",
    "assets/images/10.jpg",
    "assets/images/11.jpg",
    "assets/images/12.jpg",
    "assets/images/13.jpg",
    "assets/images/14.jpg",
    "assets/images/15.jpg",
    "assets/images/16.jpg",
    "assets/images/17.jpg",
    "assets/images/18.jpg",
    "assets/images/19.jpg",
    "assets/images/20.jpg",
  ];

  @override
  void initState() {
    super.initState();

    // Timer to auto scroll
    Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_currentIndex < images.length - 1) {
        _currentIndex++;
      } else {
        _currentIndex = 0;
      }
      if (_pageController.hasClients) {
        _pageController.animateToPage(
          _currentIndex,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;

    return SizedBox(
      height: screenHeight * 0.25,
      child: PageView.builder(
        controller: _pageController,
        itemCount: images.length,
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                images[index],
                fit: BoxFit.fill, // غطّي المساحة من غير قطع كبير
                width: double.infinity,
              ),
            ),
          );
        },
      ),
    );
  }
}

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
      "subtitle": "- Captin Simon Tahamata",
    },
    {
      "image": "assets/images/23.jpg",
      "title": "Women football coach",
      "subtitle": "- captain SHana",
    },
    {
      "image": "assets/images/24.jpg",
      "title": "Netherlands national team player",
      "subtitle": "- Aaron Winter",
    },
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

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.28,
      width: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/21.jpg"), // الخلفية الثابتة
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        color: Colors.black.withOpacity(0.4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: const Text(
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
                mainAxisAlignment: MainAxisAlignment.center,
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
                              return Center(
                                child: Image.asset(
                                  sliderData[index]["image"]!,
                                  width: 120,
                                  height: 120,
                                  fit: BoxFit.fill,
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
                    child: Center(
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