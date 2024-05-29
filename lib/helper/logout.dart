import 'package:newcairo/di_container.dart';
import 'package:newcairo/helper/navigation/push_and_finish.dart';
import 'package:newcairo/provider/auth_provider.dart';
import 'package:newcairo/services/navigation_services.dart';
import 'package:newcairo/view/screen/auth/auth_screen.dart';
import 'package:provider/provider.dart';

Future<void> logout() async {
  Provider.of<AuthProvider>(locator<NavigationServices>().navigatorKey!.currentContext!, listen: false).clearUser();
  pushAndFinish(locator<NavigationServices>().navigatorKey!.currentContext!, AuthScreen());
}
