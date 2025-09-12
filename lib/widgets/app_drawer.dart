// ========== Drawer ==========
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:newcairo/util/app_constants.dart';
import 'package:newcairo/widgets/system_screen.dart';
import 'package:provider/provider.dart';

import '../di_container.dart';
import '../helper/navigation/push_and_finish.dart';
import '../privacy_activity_screen.dart';
import '../provider/auth_provider.dart';
import '../provider/product_provider.dart';
import '../services/navigation_services.dart';
import '../view/screen/auth/auth_screen.dart';
import '../view/screen/category/widgets/view_category_product.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(
      locator<NavigationServices>().navigatorKey!.currentContext!,
      listen: false,
    );

    return Drawer(
      backgroundColor: const Color(0xff112c49),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Color(0xff0e223a)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset("assets/images/logo22.png", height: 60),
                  const SizedBox(height: 12),
                  const Text(
                    "United Sports",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                  const Text(
                    "Empowering Athletes & Clubs",
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),

            // ===== Account =====
            if (!isGuest) ... [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: Text(
                  "Account",
                  style: TextStyle(
                    color: Colors.white70,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),

              ListTile(
                leading: const Icon(Icons.logout, color: Colors.white),
                title: const Text("Logout", style: TextStyle(color: Colors.white)),
                onTap: () {
                  authProvider.clearUser();
                  pushAndFinish(
                    locator<NavigationServices>().navigatorKey!.currentContext!,
                    AuthScreen(),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.delete_forever, color: Colors.redAccent),
                title: const Text("Delete Account",
                    style: TextStyle(color: Colors.redAccent)),
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      backgroundColor: const Color(0xff112c49),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      title: const Text("Are you sure?",
                          style: TextStyle(color: Colors.white)),
                      content: const Text(
                        "Your account will be deleted after 48 hours.",
                        style: TextStyle(color: Colors.white70),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text("No",
                              style: TextStyle(color: Colors.white)),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.redAccent),
                          onPressed: () {
                            Navigator.of(context).pop();
                            authProvider.clearUser();
                            pushAndFinish(
                              locator<NavigationServices>()
                                  .navigatorKey!
                                  .currentContext!,
                              AuthScreen(),
                            );
                          },
                          child: const Text("Yes"),
                        ),
                      ],
                    ),
                  );
                },
              ),

              const Divider(color: Colors.white24),
            ],

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Text(
                "Service",
                style: TextStyle(
                  color: Colors.white70,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.miscellaneous_services, color: Colors.white),
              title: const Text("All Services", style: TextStyle(color: Colors.white)),
              onTap: () {
                Provider.of<ProductProvider>(context, listen: false).getFilterProductList(context, category: '');
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ViewCategoryProduct(category: 'Service',)),
                );
              },
            ),

            const Divider(color: Colors.white24),
            // ===== Info Section =====
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Text(
                "Information",
                style: TextStyle(
                  color: Colors.white70,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),

            ListTile(
              leading: const Icon(Icons.info, color: Colors.white),
              title:
              const Text("About Us", style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => AboutUsScreen()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.contact_mail, color: Colors.white),
              title: const Text("Contact Us",
                  style: TextStyle(color: Colors.white)),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => const AlertDialog(
                    title: Text("Contact Us"),
                    content: Text(
                      "Email: info@ona-united.com\n"
                          "Phone: +201004450160\n"
                          "Website: https://www.ona-united.com/",
                    ),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.privacy_tip, color: Colors.white),
              title: const Text("Privacy Policy",
                  style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PrivacyPolicyScreen(),
                    ));
              },
            ),
          ],
        ),
      ),
    );
  }
}