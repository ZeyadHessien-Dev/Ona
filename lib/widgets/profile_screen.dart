// ========== Profile Screen ==========
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff112c49),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 30),

              // لوجو التطبيق
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xff0e223a),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Image.asset(
                  "assets/images/logo22.png",
                  height: 100,
                ),
              ),

              const SizedBox(height: 20),

              // الاسم
              const Text(
                "زياد حسين",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              // الإيميل
              const Text(
                "zoz@gmail.com",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 30),

              // كروت البيانات
              Card(
                color: const Color(0xff0e223a),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const ListTile(
                  leading: Icon(Icons.person, color: Colors.white),
                  title: Text(
                    "الاسم الكامل",
                    style: TextStyle(color: Colors.white70),
                  ),
                  subtitle: Text(
                    "زياد حسين",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              Card(
                color: const Color(0xff0e223a),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const ListTile(
                  leading: Icon(Icons.email, color: Colors.white),
                  title: Text(
                    "البريد الإلكتروني",
                    style: TextStyle(color: Colors.white70),
                  ),
                  subtitle: Text(
                    "zoz@gmail.com",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Card(
              //   color: const Color(0xff0e223a),
              //   shape: RoundedRectangleBorder(
              //     borderRadius: BorderRadius.circular(16),
              //   ),
              //   child: const ListTile(
              //     leading: Icon(Icons.phone, color: Colors.white),
              //     title: Text(
              //       "رقم الهاتف",
              //       style: TextStyle(color: Colors.white70),
              //     ),
              //     subtitle: Text(
              //       "+20 100 000 0000",
              //       style: TextStyle(color: Colors.white),
              //     ),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}