import 'dart:io';

import 'package:newcairo/data/model/body/register_model.dart';
import 'package:newcairo/data/model/response/area_model.dart';
import 'package:newcairo/data/model/response/governorate_model.dart';
import 'package:newcairo/localization/language_constrants.dart';
import 'package:newcairo/provider/area_provider.dart';
import 'package:newcairo/provider/auth_provider.dart';
import 'package:newcairo/util/app_constants.dart';
import 'package:newcairo/util/dimensions.dart';
import 'package:newcairo/view/baseWidget/button/custom_button.dart';
import 'package:newcairo/view/baseWidget/custom_drop_down_field.dart';
import 'package:newcairo/view/baseWidget/dialog/animated_custom_dialog.dart';
import 'package:newcairo/view/baseWidget/textfield/custom_password_textfield.dart';
import 'package:newcairo/view/baseWidget/textfield/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:newcairo/view/screen/home/home_screen.dart';
import 'package:provider/provider.dart';
import '../../../../activity_screen.dart';
import '../../../../data/model/body/login_model.dart';
import '../../../../helper/email_checker.dart';
import '../../../../privacy_activity_screen.dart';
import '../../../../util/images.dart';
import '../../../baseWidget/dialog/error_alert_dialog.dart';
import '../../../baseWidget/show_custom_snakbar.dart';
import '../../../baseWidget/web_view_screen.dart';
import '../../../setting/settings_screen.dart';

class SignUpWidget extends StatefulWidget {
  @override
  _SignUpWidgetState createState() => _SignUpWidgetState();
}

class _SignUpWidgetState extends State<SignUpWidget> {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _clientNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  GlobalKey<FormState>? _formKey = GlobalKey<FormState>();
  final FocusNode _fNameFocus = FocusNode();
  final FocusNode _cNameFocus = FocusNode();
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _mFocus = FocusNode();
  final FocusNode _aFocus = FocusNode();
  final FocusNode _pFocus = FocusNode();
  RegisterModel register = RegisterModel();
  LoginModel loginBody = LoginModel();
  bool isEmailVerified = false;
  String? _selectedCategory;


  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AreaProvider>(context, listen: false).getGovernorates();
      Provider.of<AreaProvider>(context, listen: false).getAreas();
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: Dimensions.PADDING_SIZE_SMALL),
      children: [
        Form(
          key: _formKey,
          child: Column(
            children: [
              // for first and last name
              Container(
                margin: const EdgeInsets.only(left: Dimensions.MARGIN_SIZE_DEFAULT, right: Dimensions.MARGIN_SIZE_DEFAULT),
                child: Row(
                  children: [
                    Expanded(
                        child: CustomTextField(
                          hintText: getTranslated('FULL_NAME', context),
                          focusNode: _fNameFocus,
                          nextNode: _cNameFocus,
                          capitalization: TextCapitalization.words,
                          textInputAction: TextInputAction.next,
                          textInputType: TextInputType.name,
                          controller: _fullNameController,
                        )),
                    const SizedBox(width: 15),
                    Expanded(
                        child: CustomTextField(
                          hintText: getTranslated('USER_NAME', context),
                          focusNode: _cNameFocus,
                          nextNode: _emailFocus,
                          capitalization: TextCapitalization.words,
                          textInputAction: TextInputAction.next,
                          textInputType: TextInputType.name,
                          controller: _clientNameController,
                        )),
                  ],
                ),
              ),

              // for email
              Container(
                margin: const EdgeInsets.only(
                    left: Dimensions.MARGIN_SIZE_DEFAULT, right: Dimensions.MARGIN_SIZE_DEFAULT, top: Dimensions.MARGIN_SIZE_SMALL),
                child: CustomTextField(
                  hintText: getTranslated('ENTER_YOUR_EMAIL', context),
                  focusNode: _emailFocus,
                  nextNode: _mFocus,
                  textInputType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  controller: _emailController,
                ),
              ),

              // for mobile
              if (Provider.of<AuthProvider>(context, listen: false).isShowWebView)
              Container(
                margin: const EdgeInsets.only(
                    left: Dimensions.MARGIN_SIZE_DEFAULT, right: Dimensions.MARGIN_SIZE_DEFAULT, top: Dimensions.MARGIN_SIZE_SMALL),
                child: CustomTextField(
                  hintText: getTranslated('ENTER_MOBILE_NUMBER', context),
                  focusNode: _mFocus,
                  nextNode: _aFocus,
                  textInputAction: TextInputAction.next,
                  textInputType: TextInputType.phone,
                  controller: _mobileController,
                ),
              ),

              // for address
              if (Provider.of<AuthProvider>(context, listen: false).isShowWebView)
              Container(
                margin: const EdgeInsets.only(
                    left: Dimensions.MARGIN_SIZE_DEFAULT, right: Dimensions.MARGIN_SIZE_DEFAULT, top: Dimensions.MARGIN_SIZE_SMALL),
                child: CustomTextField(
                  hintText: getTranslated('add_Address', context),
                  controller: _addressController,
                  focusNode: _aFocus,
                  nextNode: _pFocus,
                  textInputAction: TextInputAction.next,
                  textInputType: TextInputType.streetAddress,
                ),
              ),

              // for password
              Container(
                margin: const EdgeInsets.only(
                  left: Dimensions.MARGIN_SIZE_DEFAULT,
                  right: Dimensions.MARGIN_SIZE_DEFAULT,
                  top: Dimensions.MARGIN_SIZE_SMALL,
                ),
                child: CustomPasswordTextField(
                  hintTxt: getTranslated('PASSWORD', context),
                  focusNode: _pFocus,
                  textInputAction: TextInputAction.done,
                  controller: _passwordController,
                ),
              ),

              SizedBox(height: 10),

              // for radio-box
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: RadioListTile<String>(
                          title: Text(getTranslated("Association & National teams", context), style: TextStyle(fontSize: 12)),
                          value: getTranslated("Association & National teams", context),
                          groupValue: _selectedCategory,
                          onChanged: (value) {
                            setState(() {
                              _selectedCategory = value!;
                            });
                          },
                          dense: true,
                        ),
                      ),
                      Expanded(
                        child: RadioListTile<String>(
                          title: Text(getTranslated("Clubs", context), style: TextStyle(fontSize: 12)),
                          value: getTranslated("Clubs", context),
                          groupValue: _selectedCategory,
                          onChanged: (value) {
                            setState(() {
                              _selectedCategory = value!;
                            });
                          },
                          dense: true,
                        ),
                      ),
                    ],
                  ),

                  Row(
                    children: [
                      Expanded(
                        child: RadioListTile<String>(
                          title: Text(getTranslated("Players & individual", context), style: TextStyle(fontSize: 12)),
                          value: getTranslated("Players & individual", context),
                          groupValue: _selectedCategory,
                          onChanged: (value) {
                            setState(() {
                              _selectedCategory = value!;
                            });
                          },
                          dense: true,
                        ),
                      ),
                    ],
                  ),
                ],
              )

            ],
          ),
        ),
        //
        // // Governorates
        // Consumer<AreaProvider>(
        //   builder: (context, areaProvider, _) {
        //     final enabled = areaProvider.governorates.isNotEmpty;
        //
        //     return Padding(
        //       padding: const EdgeInsets.only(top: Dimensions.MARGIN_SIZE_SMALL),
        //       child: CustomDropDownField<GovernorateModel>(
        //         items: areaProvider.governorates,
        //         title: 'main_area'.tr(context),
        //         initSelection: areaProvider.selectedGovernorate,
        //         isSelected: (item, selected) => item.id == selected?.id,
        //         onItemSelected: (gov) {
        //           areaProvider.selectGovernorate(gov);
        //         },
        //         enabled: enabled,
        //         selectedItemTitle: (item) => item.title,
        //         onClear: areaProvider.selectedGovernorate != null
        //             ? () {
        //                 areaProvider.clearSelection();
        //                 FocusScope.of(context).unfocus();
        //               }
        //             : null,
        //         hintText: 'main_area'.tr(context),
        //         validator: (value) {
        //           if (value!.isEmpty || context.read<AreaProvider>().selectedGovernorate == null) {
        //             return 'main_area_required'.tr(context);
        //           }
        //           return null;
        //         },
        //       ),
        //     );
        //   },
        // ),
        //
        // // Area
        // Consumer<AreaProvider>(
        //   builder: (context, areaProvider, _) {
        //     final enabled = areaProvider.selectedGovernorate != null && areaProvider.areas.isNotEmpty;
        //
        //     return CustomDropDownField<AreaModel>(
        //       items: areaProvider.getAreasInSelectedGov,
        //       title: 'sub_area'.tr(context),
        //       initSelection: areaProvider.selectedArea,
        //       isSelected: (item, selected) => item.id == selected?.id,
        //       onItemSelected: (area) {
        //         areaProvider.selectArea(area);
        //       },
        //       enabled: enabled,
        //       selectedItemTitle: (item) => item.title,
        //       onClear: areaProvider.selectedArea != null
        //           ? () {
        //               areaProvider.clearArea();
        //               FocusScope.of(context).unfocus();
        //             }
        //           : null,
        //       hintText: 'sub_area'.tr(context),
        //       validator: (value) {
        //         if (value!.isEmpty || context.read<AreaProvider>().selectedGovernorate == null) {
        //           return 'sub_area_required'.tr(context);
        //         }
        //         return null;
        //       },
        //     );
        //   },
        // ),

        // for register button
        Container(
          margin: const EdgeInsets.only(left: 20, right: 20, bottom: 20, top: 20),
          child: Provider.of<AuthProvider>(context).isLoading
              ? Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(
                Theme.of(context).primaryColor,
              ),
            ),
          )
              : CustomButton(onTap: addUser, buttonText: getTranslated('SIGN_UP', context)),
        ),
        SizedBox(
          height: 24,
        ),
        // // for change language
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
    );
  }

  addUser() async {
    FocusScope.of(context).unfocus();

    if (_formKey!.currentState!.validate()) {
      _formKey!.currentState!.save();
      isEmailVerified = true;

      String fullName = _fullNameController.text.trim();
      String clientName = _clientNameController.text.trim();
      String email = _emailController.text.trim();
      String mobile = _mobileController.text.trim();
      String address = _addressController.text.trim();
      String password = _passwordController.text.trim();
      final governorate = Provider.of<AreaProvider>(context, listen: false).selectedGovernorate;
      final area = Provider.of<AreaProvider>(context, listen: false).selectedArea;

      if (fullName.isEmpty) {
        showCustomSnackBar(getTranslated('NAME_FIELD_MUST_BE_REQUIRED', context), context);
        return;
      }
      else if (clientName.isEmpty) {
        showCustomSnackBar(getTranslated('username_field_is_required', context), context);
        return;
      }
      else if (email.isEmpty) {
        showCustomSnackBar(getTranslated('EMAIL_MUST_BE_REQUIRED', context), context);
        return;
      }
      else if (EmailChecker.isNotValid(email)) {
        showCustomSnackBar(getTranslated('enter_valid_email_address', context), context);
      }
      else if (mobile.isEmpty && Platform.isAndroid && Provider.of<AuthProvider>(context, listen: false).isShowWebView) {
        showCustomSnackBar(getTranslated('PHONE_MUST_BE_REQUIRED', context), context);
        return;
      }
      else if (address.isEmpty && Provider.of<AuthProvider>(context, listen: false).isShowWebView) {
        showCustomSnackBar(getTranslated('PHONE_MUST_BE_REQUIRED', context), context);
        return;
      }
      else if (password.isEmpty) {
        showCustomSnackBar(getTranslated('PHONE_MUST_BE_REQUIRED', context), context);
        return;
      }
      // else if (area == null) {
      //   showCustomSnackBar(getTranslated('main_area_required', context), context);
      // }
      // else if (governorate == null) {
      //   showCustomSnackBar(getTranslated('sub_area_required', context), context);
      // }
      if (_selectedCategory == null) {
        showCustomSnackBar(getTranslated('select_category', context), context);
        return;
      }
      else {
        Provider.of<AuthProvider>(context, listen: false).getToken();
        register.fullName = _fullNameController.text.trim();
        register.clientName = _clientNameController.text.trim();
        register.email = _emailController.text.trim();
        register.mobile = _mobileController.text.trim();
        register.address = _addressController.text.trim();
        register.tokenId = Provider.of<AuthProvider>(context, listen: false).token;
        register.password = _passwordController.text.trim();
        // register.governorateId = governorate?.id;
        // register.areaId = area?.id;
        register.selectedCountry = _selectedCategory;
        debugPrint("register json ${register.toJson()}");
        await Provider.of<AuthProvider>(context, listen: false).registration(register, routeLogin);
      }
    } else {
      isEmailVerified = false;
    }
  }

  routeLogin(bool isRoute, String email, String password, String errorMessage) async {
    if (isRoute) {
      Provider.of<AuthProvider>(context, listen: false).getToken();
      loginBody.email = email;
      loginBody.password = password;
      loginBody.token = Provider.of<AuthProvider>(context, listen: false).token;
      // clear register data
      Provider.of<AreaProvider>(context, listen: false).clearSelection();

      await Provider.of<AuthProvider>(context, listen: false).login(loginBody, route);
    } else {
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

  route(bool isRoute, String errorMessage) async {
    var isShowWebView = Provider.of<AuthProvider>(context, listen: false).isShowWebView;
    if (isRoute) {
      if (isShowWebView) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (BuildContext context) => WebViewScreen(
              url: '${AppConstants.WEBVIEW_WITH_TOKEN_URL}/${loginBody.token}',
            ),
          ),
        );
      } else {
        isGuest = false;
        Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (BuildContext context) => MainPage()));
      }
    } else {
      showCustomSnackBar(errorMessage, context);
    }
  }
}
