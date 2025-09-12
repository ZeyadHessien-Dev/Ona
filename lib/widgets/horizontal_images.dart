import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:newcairo/widgets/trainer_details_screen.dart';

class HorizontalImages extends StatefulWidget {

  @override
  State<HorizontalImages> createState() => _HorizontalImagesState();
}

class _HorizontalImagesState extends State<HorizontalImages> {
  final PageController _pageController = PageController(viewportFraction: 0.8);
  int _currentIndex = 0;

  final List<List<Map<String, String>>> trainersDetails = [
    // 1
    [
      {"title": "Name", "description": "Coach Ahmed"},
      {"title": "Experience", "description": "10 years in sports training"},
      {"title": "Specialization", "description": "Weight loss - Fitness - Bodybuilding"},
      {"title": "Certificates", "description": "Certified by the International Federation + Diploma in Sports Nutrition"},
      {"title": "Trainees", "description": "Over 500 trainees with excellent results"},
      {"title": "Championships", "description": "Participated in 3 local bodybuilding competitions"},
      {"title": "Training System", "description": "Personalized plan + weekly follow-up"},
      {"title": "Nutrition", "description": "Nutrition plans for all goals (weight loss / weight gain / muscle building)"},
      {"title": "Availability", "description": "Available daily from 10 AM to 10 PM"},
      {"title": "City", "description": "Cairo - Nasr City"},
      {"title": "Languages", "description": "Arabic / English"},
      {"title": "Online", "description": "Available for online training via Zoom"},
      {"title": "Gym", "description": "Collaborates with 5 major gyms"},
      {"title": "Phone", "description": "01012345678"},
      {"title": "About", "description": "Certified coach with long experience in fitness and nutrition, helped hundreds reach their health goals."},
    ],

    // 2
    [
      {"title": "Name", "description": "Coach Mohamed"},
      {"title": "Experience", "description": "8 years in sports training"},
      {"title": "Specialization", "description": "Fitness - HIIT - CrossFit"},
      {"title": "Certificates", "description": "Certified by the American Sports Academy"},
      {"title": "Trainees", "description": "Over 300 trainees"},
      {"title": "Championships", "description": "Participated in international CrossFit competitions"},
      {"title": "Training System", "description": "Online sessions + nutrition programs"},
      {"title": "Nutrition", "description": "Specialized in high-protein diets"},
      {"title": "Availability", "description": "Available from 9 AM to 9 PM"},
      {"title": "City", "description": "Alexandria"},
      {"title": "Languages", "description": "Arabic / English"},
      {"title": "Online", "description": "Available for online training + daily follow-up"},
      {"title": "Gym", "description": "Head trainer at Gym X"},
      {"title": "Phone", "description": "01198765432"},
      {"title": "About", "description": "Specialized CrossFit and HIIT trainer with strong experience in fitness improvement."},
    ],

    // 3
    [
      {"title": "Name", "description": "Coach Youssef"},
      {"title": "Experience", "description": "12 years of experience"},
      {"title": "Specialization", "description": "Bodybuilding - Muscle Building"},
      {"title": "Certificates", "description": "IFBB Certified Trainer"},
      {"title": "Trainees", "description": "Over 700 trainees"},
      {"title": "Championships", "description": "1st place in 2019 bodybuilding competition"},
      {"title": "Training System", "description": "Weekly programs + photo check-in"},
      {"title": "Nutrition", "description": "Bulking and cutting diet plans"},
      {"title": "Availability", "description": "12 PM to 12 Midnight"},
      {"title": "City", "description": "Giza"},
      {"title": "Languages", "description": "Arabic"},
      {"title": "Online", "description": "Available via personal app"},
      {"title": "Gym", "description": "Collaborates with Gold Gym"},
      {"title": "Phone", "description": "01234567890"},
      {"title": "About", "description": "Former bodybuilding champion with expertise in professional personal training."},
    ],

    // 4
    [
      {"title": "Name", "description": "Coach Khaled"},
      {"title": "Experience", "description": "6 years"},
      {"title": "Specialization", "description": "Women's training - Postnatal fitness"},
      {"title": "Certificates", "description": "Certified women's fitness trainer"},
      {"title": "Trainees", "description": "150 female trainees"},
      {"title": "Championships", "description": "International workshops"},
      {"title": "Training System", "description": "Private / Online sessions"},
      {"title": "Nutrition", "description": "Specialized women’s diet programs"},
      {"title": "Availability", "description": "10 AM to 8 PM"},
      {"title": "City", "description": "New Cairo"},
      {"title": "Languages", "description": "Arabic / English"},
      {"title": "Online", "description": "Available via Zoom"},
      {"title": "Gym", "description": "Collaborates with Fit Lady Gym"},
      {"title": "Phone", "description": "01511223344"},
      {"title": "About", "description": "Specialist in women's fitness and post-pregnancy health."},
    ],

    // 5
    [
      {"title": "Name", "description": "Coach Sami"},
      {"title": "Experience", "description": "15 years"},
      {"title": "Specialization", "description": "Rehabilitation - Sports physiotherapy"},
      {"title": "Certificates", "description": "Master’s degree in sports physiotherapy"},
      {"title": "Trainees", "description": "200 rehabilitation trainees"},
      {"title": "Championships", "description": "Worked with football teams"},
      {"title": "Training System", "description": "Individual rehab sessions"},
      {"title": "Nutrition", "description": "Rehabilitation nutrition plans"},
      {"title": "Availability", "description": "11 AM to 7 PM"},
      {"title": "City", "description": "Mohandessin"},
      {"title": "Languages", "description": "Arabic / English"},
      {"title": "Online", "description": "Online consultations"},
      {"title": "Gym", "description": "Collaborates with medical centers"},
      {"title": "Phone", "description": "01099887766"},
      {"title": "About", "description": "Specialized in sports rehabilitation and injury recovery."},
    ],

    // 6
    [
      {"title": "Name", "description": "Coach Amr"},
      {"title": "Experience", "description": "7 years"},
      {"title": "Specialization", "description": "Boxing - Martial Arts"},
      {"title": "Certificates", "description": "Certified boxing trainer"},
      {"title": "Trainees", "description": "120 fighters"},
      {"title": "Championships", "description": "Participated in local boxing competitions"},
      {"title": "Training System", "description": "Individual + group training"},
      {"title": "Nutrition", "description": "Diet programs for fighters"},
      {"title": "Availability", "description": "2 PM to 10 PM"},
      {"title": "City", "description": "Mansoura"},
      {"title": "Languages", "description": "Arabic"},
      {"title": "Online", "description": "Available via video training"},
      {"title": "Gym", "description": "Collaborates with Fight Club Gym"},
      {"title": "Phone", "description": "01122334455"},
      {"title": "About", "description": "Extensive experience in boxing and martial arts."},
    ],

    // 7
    [
      {"title": "Name", "description": "Coach Marwan"},
      {"title": "Experience", "description": "9 years"},
      {"title": "Specialization", "description": "Swimming - Aquatic training"},
      {"title": "Certificates", "description": "International swimming coach"},
      {"title": "Trainees", "description": "400 swimmers"},
      {"title": "Championships", "description": "University national team coach"},
      {"title": "Training System", "description": "Private and group swimming classes"},
      {"title": "Nutrition", "description": "Aquatic nutrition"},
      {"title": "Availability", "description": "8 AM to 6 PM"},
      {"title": "City", "description": "Cairo - Maadi"},
      {"title": "Languages", "description": "Arabic / English"},
      {"title": "Online", "description": "Online theoretical sessions"},
      {"title": "Gym", "description": "Collaborates with swimming clubs"},
      {"title": "Phone", "description": "01222334455"},
      {"title": "About", "description": "Expert swimming coach with vast experience teaching kids and adults."},
    ],

    // 8
    [
      {"title": "Name", "description": "Coach Hany"},
      {"title": "Experience", "description": "11 years"},
      {"title": "Specialization", "description": "Running - Marathon"},
      {"title": "Certificates", "description": "Certified running coach"},
      {"title": "Trainees", "description": "350 runners"},
      {"title": "Championships", "description": "Participated in international marathon"},
      {"title": "Training System", "description": "Weekly running plans"},
      {"title": "Nutrition", "description": "Runners’ diet programs"},
      {"title": "Availability", "description": "6 AM to 6 PM"},
      {"title": "City", "description": "Tanta"},
      {"title": "Languages", "description": "Arabic"},
      {"title": "Online", "description": "Online training available"},
      {"title": "Gym", "description": "Collaborates with running clubs"},
      {"title": "Phone", "description": "01555667788"},
      {"title": "About", "description": "Specialist in running and marathon preparation."},
    ],

    // 9
    [
      {"title": "Name", "description": "Coach Ali"},
      {"title": "Experience", "description": "13 years"},
      {"title": "Specialization", "description": "Yoga - Meditation"},
      {"title": "Certificates", "description": "International yoga certificate"},
      {"title": "Trainees", "description": "250 trainees"},
      {"title": "Championships", "description": "Participated in international yoga festivals"},
      {"title": "Training System", "description": "Daily yoga sessions"},
      {"title": "Nutrition", "description": "Healthy vegetarian diet"},
      {"title": "Availability", "description": "7 AM to 9 PM"},
      {"title": "City", "description": "Dahab"},
      {"title": "Languages", "description": "Arabic / English / French"},
      {"title": "Online", "description": "Yoga online sessions"},
      {"title": "Gym", "description": "Yoga centers"},
      {"title": "Phone", "description": "01055667788"},
      {"title": "About", "description": "Yoga trainer with deep expertise in meditation and breathing."},
    ],

    // 10
    [
      {"title": "Name", "description": "Coach Karim"},
      {"title": "Experience", "description": "5 years"},
      {"title": "Specialization", "description": "Zumba - Dance fitness"},
      {"title": "Certificates", "description": "Certified Zumba trainer"},
      {"title": "Trainees", "description": "180 trainees"},
      {"title": "Championships", "description": "International workshops"},
      {"title": "Training System", "description": "Group dance sessions"},
      {"title": "Nutrition", "description": "Weight loss programs with dance"},
      {"title": "Availability", "description": "4 PM to 10 PM"},
      {"title": "City", "description": "Cairo - New Cairo"},
      {"title": "Languages", "description": "Arabic / English"},
      {"title": "Online", "description": "Dance sessions via Zoom"},
      {"title": "Gym", "description": "Collaborates with Dance Studio"},
      {"title": "Phone", "description": "01144556677"},
      {"title": "About", "description": "Zumba and dance fitness trainer with fun and effective classes."},
    ],

    // 11
    [
      {"title": "Name", "description": "Coach Hossam"},
      {"title": "Experience", "description": "14 years"},
      {"title": "Specialization", "description": "Strength training - Powerlifting"},
      {"title": "Certificates", "description": "Certified strength coach"},
      {"title": "Trainees", "description": "400 athletes"},
      {"title": "Championships", "description": "Medals in weightlifting competitions"},
      {"title": "Training System", "description": "Individual strength plans"},
      {"title": "Nutrition", "description": "High-calorie diets"},
      {"title": "Availability", "description": "1 PM to 11 PM"},
      {"title": "City", "description": "Ismailia"},
      {"title": "Languages", "description": "Arabic"},
      {"title": "Online", "description": "Training programs via app"},
      {"title": "Gym", "description": "Power Gym"},
      {"title": "Phone", "description": "01288990077"},
      {"title": "About", "description": "Expert in strength and powerlifting training."},
    ],

    // 12
    [
      {"title": "Name", "description": "Coach Sherif"},
      {"title": "Experience", "description": "10 years"},
      {"title": "Specialization", "description": "Parkour - Gymnastics"},
      {"title": "Certificates", "description": "Certified gymnastics coach"},
      {"title": "Trainees", "description": "220 trainees"},
      {"title": "Championships", "description": "Local parkour competitions"},
      {"title": "Training System", "description": "Free movement sessions"},
      {"title": "Nutrition", "description": "High-energy meals"},
      {"title": "Availability", "description": "3 PM to 9 PM"},
      {"title": "City", "description": "Port Said"},
      {"title": "Languages", "description": "Arabic / English"},
      {"title": "Online", "description": "Parkour courses online"},
      {"title": "Gym", "description": "Free Run Gym"},
      {"title": "Phone", "description": "01066778899"},
      {"title": "About", "description": "Specialist in free running and gymnastics training."},
    ],

    // 13
    [
      {"title": "Name", "description": "Coach Rami"},
      {"title": "Experience", "description": "9 years"},
      {"title": "Specialization", "description": "Climbing - Outdoor activities"},
      {"title": "Certificates", "description": "Certified climbing coach"},
      {"title": "Trainees", "description": "100 climbers"},
      {"title": "Championships", "description": "International climbing expeditions"},
      {"title": "Training System", "description": "Outdoor training + camps"},
      {"title": "Nutrition", "description": "Energy and endurance diets"},
      {"title": "Availability", "description": "8 AM to 8 PM"},
      {"title": "City", "description": "Sharm El Sheikh"},
      {"title": "Languages", "description": "Arabic / English"},
      {"title": "Online", "description": "Online theory sessions"},
      {"title": "Gym", "description": "Outdoor Adventure Club"},
      {"title": "Phone", "description": "01577889900"},
      {"title": "About", "description": "Climbing and outdoor activities coach with long experience."},
    ],
  ];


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
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => TrainerDetailsScreen(
                    imagePath: images[index],
                    details: trainersDetails[index],
                  ),
                ),
              );

            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  images[index],
                  fit: BoxFit.fill,
                  width: double.infinity,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
