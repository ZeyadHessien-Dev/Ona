import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView(
            children: [
              // بداية كرت الإشعار
              Card(
                color: Color(0xFF1E1E1E), // لون خلفية الكرت داكن
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.0),
                ),
                child: ListTile(
                  leading: const Icon(
                    Icons.notifications_active,
                    color: Color(0xFFF7C53A), // لون أيقونة الإشعار
                    size: 30,
                  ),
                  title: const Text(
                    "مرحبا بك",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.right,
                  ),
                  subtitle: const Text(
                    "نرحب بك في تطبيقنا لمتابعة الرياضة و الخدمات بسهرلة نؤكد لك سوف تحظي بخدمات مميزة",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                    textAlign: TextAlign.right,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 10.0,
                    horizontal: 16.0,
                  ),
                ),
              ),
              // يمكنك إضافة المزيد من الإشعارات هنا كعناصر ListView
            ],
          ),
        ),
      ),
    );
  }
}
