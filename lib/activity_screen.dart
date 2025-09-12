// ========== MainPage ==========
import 'package:flutter/material.dart';
import 'package:newcairo/provider/auth_provider.dart';
import 'package:newcairo/provider/product_provider.dart';
import 'package:newcairo/util/app_constants.dart';
import 'package:newcairo/view/screen/auth/auth_screen.dart';
import 'package:newcairo/view/screen/category/widgets/view_category_product.dart';
import 'package:newcairo/view/setting/settings_screen.dart';
import 'package:newcairo/widgets/app_drawer.dart';
import 'package:newcairo/widgets/messages_screen.dart';
import 'package:newcairo/widgets/notification_screen.dart';
import 'package:newcairo/widgets/profile_screen.dart';
import 'package:newcairo/widgets/setting_screen.dart';
import 'package:newcairo/widgets/sport_home_content.dart';
import 'package:provider/provider.dart';

class MainPage extends StatefulWidget {
  const MainPage({Key? key}) : super(key: key);

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const SportsHomeContent(),          // 0 - Home
    const MessagesScreen(),             // 1 - Messages
    const NotificationsScreen(),        // 2 - Notifications
    const ProfileScreen(),              // 3 - Profile
    const ViewCategoryProduct(          // 4 - Service
      category: 'Service',
      showAppbar: false,
    ),
    SettingsScreenAAAA(),               // 5 - Settings
  ];

  void _onItemTapped(int index) {
    if ((index == 3 || index == 1 || index == 2) && isGuest) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => AuthScreen()),
      );
    } else {
      if (index == 4) { // 👈 Service Tab
        Provider.of<ProductProvider>(context, listen: false)
            .getFilterProductList(context, category: '');
      }
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff112c49),
      appBar: AppBar(
        backgroundColor: const Color(0xff112c49),
        elevation: 0,
        title: Image.asset("assets/images/logo22.png", height: 40),
        centerTitle: true,
      ),
      drawer: const AppDrawer(),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xff112c49),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal, fontSize: 12),
        showUnselectedLabels: true,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: [
          const BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          const BottomNavigationBarItem(icon: Icon(Icons.message), label: "Messages"),
          const BottomNavigationBarItem(icon: Icon(Icons.notifications), label: "Notifications"),
          BottomNavigationBarItem(icon: const Icon(Icons.person), label: isGuest ? "Log in" : "Profile"),
          const BottomNavigationBarItem(icon: Icon(Icons.miscellaneous_services), label: "Service"), // 👈 بقت قبل Settings
          const BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
        ],
      ),
    );
  }
}
