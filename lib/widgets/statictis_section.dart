import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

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
