import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:game_on/generated/assets.dart';
import 'package:game_on/main.dart';
import 'package:game_on/res/aap_colors.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:game_on/res/components/app_bar.dart';
import 'package:game_on/res/components/app_btn.dart';
import 'package:game_on/res/components/container_widget.dart';
import 'package:game_on/res/components/custom_textfield.dart';
import 'package:game_on/res/components/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:game_on/res/view_model/auth_view_model.dart';
import 'package:game_on/utils/routes/routes_name.dart';
import 'package:game_on/view/home/lottery/trx/res/no_data_found.dart';
import 'package:game_on/view/home/lottery/wingo/res/size_const.dart';
import 'package:provider/provider.dart';
import 'package:game_on/utils/utils.dart';
import 'package:game_on/view/account/service_center/customer_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool selectedButton = true;
  bool hidePassword = true;
  bool rememberPass = false;
  bool activeButton = true;
  TextEditingController phoneCon = TextEditingController();
  TextEditingController emailCon = TextEditingController();
  TextEditingController passwordCon = TextEditingController();
  TextEditingController passwordConn = TextEditingController();

  /// Check internet
  ConnectivityResult _connectionStatus = ConnectivityResult.none;
  final Connectivity _connectivity = Connectivity();
  Future<void> initConnectivity() async {
    late ConnectivityResult result;
    try {
      result = await _connectivity.checkConnectivity();
    } on PlatformException catch (e) {
      // ignore: avoid_print
      print(e.toString());
      return;
    }

    if (!mounted) {
      return Future.value(null);
    }

    return _updateConnectionStatus(result);
  }

  Future<void> _updateConnectionStatus(ConnectivityResult result) async {
    setState(() {
      _connectionStatus = result;
    });
  }

  @override
  void initState() {
    initConnectivity();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthViewModel>(context);
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) async {
        final shouldExit = await Utils.showExitConfirmation(context);
        if (shouldExit == true) {
          SystemNavigator.pop(); // or any exit logic
        }
      },
      child: Scaffold(
        appBar: GradientAppBar(
          centerTitle: true,
          title: textWidget(
              text: 'Game On',
              fontWeight: FontWeight.w600,
              fontSize: 28,
              color: AppColors.whiteColor),
        ),
        body: _connectionStatus == ConnectivityResult.none
            ? const Center(child: NotFoundData())
            : paddingContainer(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    CircleAvatar(
                        radius: 70,
                        backgroundColor: AppColors.white.withOpacity(0.2),
                        child: Image.asset(
                          Assets.iconsPersonIcon,
                          color: Colors.white,
                        )),
                    Sizes.spaceHeight10,
                    textWidget(
                        text: 'Login',
                        fontWeight: FontWeight.w600,
                        fontSize: 22,
                        color: AppColors.whiteColor),
                    textWidget(
                        text:
                            'Please Login with your Phone number or Email\nIf you Forget your Password, Please Contact Customer Service',
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: AppColors.whiteColor),
                    Sizes.spaceHeight30,
                    Row(
                      children: [
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedButton = !selectedButton;
                              activeButton = !activeButton;
                            });
                          },
                          child: Container(
                            height: height * 0.08,
                            width: width * 0.45,
                            decoration: BoxDecoration(
                                border: Border(
                                    bottom: BorderSide(
                                        color: selectedButton
                                            ? Colors.white
                                            : Colors.grey,
                                        width: 2))),
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedButton = !selectedButton;
                                  activeButton = !activeButton;
                                });
                              },
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  Image.asset(Assets.iconsPhoneTabColor,
                                      scale: 2,
                                      color: selectedButton
                                          ? AppColors.whiteColor
                                          : AppColors.unSelectColor),
                                  textWidget(
                                    text: 'Log in with phone',
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                    color: selectedButton
                                        ? AppColors.whiteColor
                                        : AppColors.unSelectColor,
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedButton = !selectedButton;
                              activeButton = !activeButton;
                            });
                          },
                          child: Container(
                            height: height * 0.08,
                            width: width * 0.45,
                            decoration: BoxDecoration(
                                border: Border(
                                    bottom: BorderSide(
                                        color: !selectedButton
                                            ? Colors.white
                                            : Colors.grey,
                                        width: 2))),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(Assets.iconsEmailTabColor,
                                    scale: 2,
                                    color: !selectedButton
                                        ? AppColors.whiteColor
                                        : AppColors.unSelectColor),
                                textWidget(
                                  text: 'Email Login',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                  color: !selectedButton
                                      ? AppColors.whiteColor
                                      : AppColors.unSelectColor,
                                )
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Sizes.spaceHeight30,
                    selectedButton
                        ? customTextFormField(
                            fillColor: Colors.transparent,
                            onChanged: (value) {
                              if (phoneCon.text.length == 10) {
                                setState(() {
                                  activeButton = !activeButton;
                                });
                              }
                            },
                            keyboardType: TextInputType.number,
                            controller: phoneCon,
                            maxLength: 10,
                            hintText: 'Please Enter the Phone number',
                            hintColor: Colors.white,
                            isBottomBorderOnly: true,
                            borderSide: const BorderSide(color: Colors.white),
                            prefixIcon: Container(
                              alignment: Alignment.center,
                              height: height * 0.02,
                              width: width * 0.05,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  textWidget(
                                      text: '+91',
                                      fontSize: 16,
                                      color: Colors.white),
                                  verticalBorder(color: Colors.white)
                                ],
                              ),
                            ),
                          )
                        : customTextFormField(
                            fillColor: Colors.transparent,
                            onChanged: (value) {
                              if (emailCon.text.isNotEmpty) {
                                setState(() {
                                  activeButton = !activeButton;
                                });
                              }
                            },
                            keyboardType: TextInputType.emailAddress,
                            controller: emailCon,
                            hintText: 'Please input your Email',
                            hintColor: Colors.white,
                            maxLines: 1,
                            isBottomBorderOnly: true,
                            suffixIcon: IconButton(
                                onPressed: () {},
                                icon: Image.asset(
                                  Assets.iconsEyeClose,
                                  scale: 2,
                                  color: Colors.transparent,
                                )),
                            borderSide: const BorderSide(color: Colors.white),
                          ),
                    Sizes.spaceHeight30,
                    customTextFormField(
                      fillColor: Colors.transparent,
                      onChanged: (value) {
                        if (emailCon.text.isNotEmpty) {
                          setState(() {
                            activeButton = !activeButton;
                          });
                        }
                      },
                      controller: passwordCon,
                      hintText: 'Please Enter Password',
                      hintColor: Colors.white,
                      maxLines: 1,
                      obscureText: hidePassword,
                      isBottomBorderOnly: true,
                      suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              hidePassword = !hidePassword;
                            });
                          },
                          icon: Image.asset(
                            hidePassword
                                ? Assets.iconsEyeClose
                                : Assets.iconsEyeOpen,
                            scale: 2,
                            color: AppColors.primaryContColor,
                          )),
                      borderSide: const BorderSide(color: Colors.white),
                    ),
                    Sizes.spaceHeight30,
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              rememberPass = !rememberPass;
                            });
                          },
                          child: Container(
                              height: height*0.025,
                              width: width*0.05,
                              alignment: Alignment.center,
                              decoration: rememberPass
                                  ? BoxDecoration(
                                      color: AppColors.greyColor,
                                      border: Border.all(
                                          color: AppColors.whiteColor),
                                    )
                                  : BoxDecoration(
                                      border: Border.all(
                                          color: AppColors.whiteColor),
                                    ),
                              child: rememberPass
                                  ? const Icon(
                                      Icons.check,
                                      color: AppColors.bgColor,
                                size: 15,
                                weight: 5,
                                    )
                                  : null),
                        ),
                         SizedBox(width: width*0.05),
                        textWidget(
                            text: 'Remember password',
                            fontSize: 15,
                            color: AppColors.whiteColor),
                      ],
                    ),
                    SizedBox(height: height * 0.07),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppBtn(
                          width: width * 0.4,
                          gradient: AppColors.loginSecondaryGrad,
                          loading: authProvider.loading,
                          title: 'Login',
                          fontSize: 20,
                          borderRadius: 5,
                          onTap: () {
                            if (selectedButton == true) {
                              if (kDebugMode) {
                                print("object");
                              }
                              authProvider.loginApi(
                                  phoneCon.text, passwordCon.text, context);
                            } else {
                              authProvider.loginApi(
                                  emailCon.text, passwordCon.text, context);
                            }
                          },
                        ),
                        AppBtn(
                            width: width * 0.4,
                            title: 'R e g i s t e r',
                            fontSize: 20,
                            titleColor: AppColors.primaryContColor,
                            borderRadius: 5,
                            onTap: () {
                              Navigator.pushNamed(
                                  context, RoutesName.registerScreenOtp,
                                  arguments: '1');
                            },
                            gradient: AppColors.unSelectedColor),
                      ],
                    ),
                    Sizes.spaceHeight10,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(
                                context, RoutesName.forgetPasswordScreen);
                          },
                          child: Column(
                            children: [
                              textWidget(
                                  text: 'Forgot password?',
                                  fontWeight: FontWeight.w500,
                                  fontSize: 15,
                                  color: AppColors.whiteColor),
                              horizontalBorder(color: Colors.white)
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        const CustomerCareService()));
                          },
                          child: Column(
                            children: [
                              textWidget(
                                  text: 'Customer Service?',
                                  fontWeight: FontWeight.w500,
                                  fontSize: 15,
                                  color: AppColors.whiteColor),
                              horizontalBorder(color: Colors.white)
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
