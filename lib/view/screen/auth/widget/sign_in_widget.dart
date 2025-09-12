// ignore_for_file: unnecessary_null_comparison
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:newcairo/data/model/body/login_model.dart';
import 'package:newcairo/localization/language_constrants.dart';
import 'package:newcairo/provider/auth_provider.dart';
import 'package:newcairo/util/app_constants.dart';
import 'package:newcairo/util/color_resources.dart';
import 'package:newcairo/util/dimensions.dart';
import 'package:newcairo/util/textStyle.dart';
import 'package:newcairo/view/baseWidget/button/custom_button.dart';
import 'package:newcairo/view/baseWidget/dialog/animated_custom_dialog.dart';
import 'package:newcairo/view/baseWidget/dialog/error_alert_dialog.dart';
import 'package:newcairo/view/baseWidget/textfield/custom_password_textfield.dart';
import 'package:newcairo/view/baseWidget/textfield/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../activity_screen.dart';
import '../../../../privacy_activity_screen.dart';
import '../../../../util/images.dart';
import '../../../baseWidget/show_custom_snakbar.dart';
import '../../../baseWidget/web_view_screen.dart';
import '../../../setting/settings_screen.dart';
import '../../home/home_screen.dart';
import '../forget_password_screen.dart';

class SignInWidget extends StatefulWidget {
  const SignInWidget({Key? key}) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _SignInWidgetState createState() => _SignInWidgetState();
}

class _SignInWidgetState extends State<SignInWidget> {
  TextEditingController? _emailController;
  TextEditingController? _passwordController;
  GlobalKey<FormState>? _formKeyLogin;
  FocusNode _emailNode = FocusNode();
  FocusNode _passNode = FocusNode();
  LoginModel loginBody = LoginModel();

  @override
  void initState() {
    super.initState();
    _formKeyLogin = GlobalKey<FormState>();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    if (Provider.of<AuthProvider>(context, listen: false).user != null) {
      _emailController!.text = Provider.of<AuthProvider>(context, listen: false).user!.email ?? "";
      _passwordController!.text = Provider.of<AuthProvider>(context, listen: false).user!.password ?? "";
    }
  }

  @override
  void dispose() {
    _emailController!.dispose();
    _passwordController!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Provider.of<AuthProvider>(context, listen: false).isRemember;
    return Form(
      key: _formKeyLogin,
      child: ListView(
        padding: const EdgeInsets.symmetric(vertical: Dimensions.PADDING_SIZE_SMALL),
        children: [
          // for Email
          Container(
            margin: const EdgeInsets.only(
                left: Dimensions.MARGIN_SIZE_LARGE, right: Dimensions.MARGIN_SIZE_LARGE, bottom: Dimensions.MARGIN_SIZE_SMALL),
            child: CustomTextField(
              hintText: getTranslated('ENTER_YOUR_EMAIL', context),
              focusNode: _emailNode,
              nextNode: _passNode,
              textInputType: TextInputType.emailAddress,
              controller: _emailController,
            ),
          ),

          // for Password
          Container(
            margin: const EdgeInsets.only(
                left: Dimensions.MARGIN_SIZE_LARGE, right: Dimensions.MARGIN_SIZE_LARGE, bottom: Dimensions.MARGIN_SIZE_DEFAULT),
            child: CustomPasswordTextField(
              hintTxt: getTranslated('ENTER_YOUR_PASSWORD', context),
              textInputAction: TextInputAction.done,
              focusNode: _passNode,
              controller: _passwordController,
            ),
          ),

          // for remember and forget password
          Container(
            margin: const EdgeInsets.only(left: Dimensions.MARGIN_SIZE_SMALL, right: Dimensions.MARGIN_SIZE_SMALL),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Consumer<AuthProvider>(
                      builder: (context, authProvider, child) => Checkbox(
                        checkColor: ColorResources.WHITE,
                        activeColor: Theme.of(context).primaryColor,
                        value: authProvider.isRemember,
                        onChanged: authProvider.updateRemember,
                      ),
                    ),
                    Text(getTranslated('REMEMBER', context), style: cairoRegular),
                  ],
                ),
                InkWell(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ForgetPasswordScreen())),
                  child: Text(getTranslated('FORGET_PASSWORD', context),
                      style: cairoRegular.copyWith(color: ColorResources.getLightSkyBlue(context))),
                ),
              ],
            ),
          ),

          // for signIn button
          Container(
            margin: const EdgeInsets.only(
              left: Dimensions.MARGIN_SIZE_LARGE,
              right: Dimensions.MARGIN_SIZE_LARGE,
              bottom: Dimensions.MARGIN_SIZE_LARGE,
              top: Dimensions.MARGIN_SIZE_DEFAULT,
            ),
            child: Provider.of<AuthProvider>(context).isLoading
                ? Center(
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Theme.of(context).primaryColor,
                      ),
                    ),
                  )
                : CustomButton(
                    onTap: loginUser,
                    buttonText: getTranslated('SIGN_IN', context),
                  ),
          ),
          // const SizedBox(height: 12),
          if (Provider.of<AuthProvider>(context, listen: false).isShowWebView)
            TextButton(
              onPressed: () {
                final url = "${AppConstants.DOMAIN}/Mobile/index";
                Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => WebViewScreen(url: url)));
                // Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => SportsHomePage()));
              },
              child: Text(
                getTranslated('CONTINUE_AS_GUEST', context),
                style: cairoSemiBold,
              ),
            ),

          if (!Provider.of<AuthProvider>(context, listen: false).isShowWebView)
            TextButton(
              onPressed: () {
                // final url = "${AppConstants.DOMAIN}/Mobile/index";
                // Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => WebViewScreen(url: url)));
                isGuest = true;
                Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => MainPage()));
              },
              child: Text(
                getTranslated('CONTINUE_AS_GUEST', context),
                style: cairoSemiBold,
              ),
            ),
          SizedBox(height: 24),
          // for change language
          // TitleButton(
          //   image: Images.language,
          //   title: getTranslated('choose_language', context),
          //   onTap: () => showAnimatedDialog(context, LanguageDialog()),
          // ),
          TitleButton(
            image: Images.about,
            title: getTranslated('privacy_policy', context),
            onTap: () {

              if (Provider.of<AuthProvider>(context, listen: false).isShowWebView) {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => WebViewScreen(url: 'https://www.elbascet.com/newcairo/Website/policy'),
                    ));
              } else {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PrivacyPolicyScreen(),
                    ));
              }
            },
          ),
        ],
      ),
    );
  }

  // void loginUser() async {
  //   if (_formKeyLogin!.currentState!.validate()) {
  //     _formKeyLogin!.currentState!.save();
  //     String email = _emailController!.text.trim();
  //     String password = _passwordController!.text.trim();
  //
  //     if (email.isEmpty) {
  //       showCustomSnackBar(getTranslated('EMAIL_MUST_BE_REQUIRED', context), context);
  //     } else if (password.isEmpty) {
  //       showCustomSnackBar(getTranslated('PASSWORD_MUST_BE_REQUIRED', context), context);
  //     } else {
  //       // await Provider.of<AuthProvider>(context,listen: false).getToken();
  //       loginBody.email = email;
  //       loginBody.password = password;
  //       // String? apnsToken = await FirebaseMessaging.instance.getAPNSToken();
  //       // debugPrint("APNS Token: $apnsToken");
  //       loginBody.token = await FirebaseMessaging.instance.getToken();
  //
  //       await Provider.of<AuthProvider>(context, listen: false).login(loginBody, route);
  //     }
  //   }
  // }

  void loginUser() async {
    if (_formKeyLogin!.currentState!.validate()) {
      _formKeyLogin!.currentState!.save();
      String email = _emailController!.text.trim();
      String password = _passwordController!.text.trim();

      if (email.isEmpty) {
        showCustomSnackBar(getTranslated('EMAIL_MUST_BE_REQUIRED', context), context);
      } else if (password.isEmpty) {
        showCustomSnackBar(getTranslated('PASSWORD_MUST_BE_REQUIRED', context), context);
      } else {
        loginBody.email = email;
        loginBody.password = password;

        String? fcmToken;

        NotificationSettings settings = await FirebaseMessaging.instance.requestPermission(
          alert: true,
          badge: true,
          sound: true,
        );

        if (settings.authorizationStatus == AuthorizationStatus.authorized) {
          if (Theme.of(context).platform == TargetPlatform.iOS) {
            String? apnsToken = await FirebaseMessaging.instance.getAPNSToken();
            if (apnsToken != null) {
              fcmToken = await FirebaseMessaging.instance.getToken();
            } else {
              debugPrint("⚠️ APNs token not available yet");
            }
          } else {
            fcmToken = await FirebaseMessaging.instance.getToken();
          }
        } else {
          debugPrint("❌ User declined or has not accepted notification permissions");
        }

        loginBody.token = fcmToken;
        debugPrint("loginBody.token: ${loginBody.token}");

        await Provider.of<AuthProvider>(context, listen: false).login(loginBody, route);
      }
    }
  }

  route(bool isRoute, String errorMessage) async {
    if (isRoute) {
      if (Provider.of<AuthProvider>(context, listen: false).isShowWebView) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (BuildContext context) => WebViewScreen(
              url: '${AppConstants.WEBVIEW_WITH_TOKEN_URL}/${loginBody.token}',
            ),
          ),
        );
      }
      else {
        isGuest = false;
        Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (BuildContext context) => MainPage()));
      }
    }
    else {
      // showCustomSnackBar(errorMessage,context);
      showAnimatedDialog(
        context,
        ErrorAlertDialog(
          errorText: errorMessage,
        ),
        isFlip: true,
      );
    }
  }
}