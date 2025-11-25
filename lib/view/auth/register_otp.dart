import 'package:flutter/foundation.dart';
import 'package:game_on/generated/assets.dart';
import 'package:game_on/main.dart';
import 'package:game_on/model/country_model.dart';
import 'package:game_on/offer/country_repo.dart';
import 'package:game_on/res/aap_colors.dart';
import 'package:game_on/res/components/app_bar.dart';
import 'package:game_on/res/components/app_btn.dart';
import 'package:game_on/res/components/text_widget.dart';
import 'package:game_on/res/view_model/auth_view_model.dart';
import 'package:game_on/utils/routes/routes_name.dart';
import 'package:game_on/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:game_on/view/home/lottery/wingo/res/size_const.dart';
import 'package:provider/provider.dart';
import '../../res/components/custom_textfield.dart';
import '../../res/components/rich_text.dart';

class RegisterScreenOtp extends StatefulWidget {
  const RegisterScreenOtp({super.key});

  @override
  State<RegisterScreenOtp> createState() => _RegisterScreenOtpState();
}

class _RegisterScreenOtpState extends State<RegisterScreenOtp> {
  bool hideSetPassword = true;
  bool hideConfirmPassword = true;
  bool readAndAgreePolicy = false;
  bool showContainer = false;
  bool show = false;
  bool isPhoneNumberValid = false;

  TextEditingController phoneCon = TextEditingController();
  TextEditingController setPasswordCon = TextEditingController();
  TextEditingController confirmPasswordCon = TextEditingController();
  TextEditingController referCode = TextEditingController();
  TextEditingController emailCon = TextEditingController();
  TextEditingController otpCon = TextEditingController();

  String selectedCountryCode = '+91';

  @override
  Widget build(BuildContext context) {
    final authApi = Provider.of<AuthViewModel>(context);
    return Scaffold(
      appBar: GradientAppBar(
          centerTitle: true,
          title: textWidget(
              text: 'Game On',
              fontWeight: FontWeight.w600,
              fontSize: 28,
              color: AppColors.whiteColor),
          gradient: AppColors.primaryGradient),
      body: Container(
        height: height,
          padding:
              EdgeInsets.fromLTRB(width * 0.05, height * 0.02, width * 0.05, 0),
          decoration: const BoxDecoration(gradient: AppColors.bgGrad),
          child: ListView(
            shrinkWrap: true,
            children: [
              textWidget(
                  text: 'Register',
                  fontWeight: FontWeight.w600,
                  fontSize: 22,
                  color: AppColors.whiteColor),
              textWidget(
                  text: 'Please register by phone number or email',
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                  color: AppColors.whiteColor),
              Sizes.spaceHeight10,
              Column(
                children: [
                  Image.asset(
                    Assets.iconsPhoneTabColor,
                    scale: 1.5,
                  ),
                  textWidget(
                      text: 'Register your phone',
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: AppColors.whiteColor),
                ],
              ),
              const Divider(),
              Sizes.spaceHeight10,
              Row(
                children: [
                  Image.asset(
                    Assets.iconsInvitationCode,
                    height: 30,
                    color: AppColors.primaryContColor,
                  ),
                  const SizedBox(width: 20),
                  textWidget(
                      text: 'Enter Referral Code',
                      fontWeight: FontWeight.w400,
                      fontSize: 18,
                      color: AppColors.whiteColor)
                ],
              ),
              customTextFormField(
                fillColor: Colors.transparent,
                keyboardType: TextInputType.number,
                controller: referCode,
                maxLines: 1,
                hintText: 'Please Enter Referral code',
                hintColor: Colors.white,
                isBottomBorderOnly: true,
                borderSide: const BorderSide(color: Colors.white),
              ),
              Sizes.spaceHeight15,
              Row(
                children: [
                  Image.asset(
                    Assets.iconsPhone,
                    height: 30,
                    color: AppColors.primaryContColor,
                  ),
                  const SizedBox(width: 20),
                  textWidget(
                      text: 'Phone Number',
                      fontWeight: FontWeight.w400,
                      fontSize: 18,
                      color: AppColors.whiteColor)
                ],
              ),
              Row(
                children: [
                  SizedBox(
                    width: 100,
                    child: GestureDetector(
                      onTap: () async {
                        String? code = await showCountryPicker(context);
                        if (code != null) {
                          selectedCountryCode = code;
                        }
                      },
                      child: customTextFormField(
                        fillColor: Colors.transparent,
                        enabled: false,
                        onChanged: (value) async {
                          String? code = await showCountryPicker(context);
                          if (code != null) {
                            selectedCountryCode = code;
                          }
                        },
                        hintText: selectedCountryCode,
                        isBottomBorderOnly: true,
                        hintColor: AppColors.whiteColor,
                        borderSide: const BorderSide(color: Colors.white),
                        suffixIcon: const RotatedBox(
                          quarterTurns: 45,
                          child: Icon(
                            Icons.arrow_forward_ios_outlined,
                            size: 15,
                            color: AppColors.whiteColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: customTextFormField(
                        keyboardType: TextInputType.phone,
                        controller: phoneCon,
                        maxLength: 10,
                        onChanged: (v) {
                          if (v.length == 10) {
                            setState(() {
                              isPhoneNumberValid = true;
                            });
                          } else {
                            setState(() {
                              isPhoneNumberValid = false;
                            });
                          }
                        },
                        hintText: 'Please enter the phone number',
                        hintColor: Colors.white,
                        isBottomBorderOnly: true,
                        fillColor: Colors.transparent,
                        borderSide: const BorderSide(color: Colors.white),
                        style: const TextStyle(color: Colors.white)),
                  ),
                ],
              ),
              if (showContainer == true && selectedCountryCode == "+91")
                Column(
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.verified,
                          color: AppColors.primaryContColor,
                        ),
                        const SizedBox(width: 20),
                        textWidget(
                          text: 'OTP',
                          fontWeight: FontWeight.w400,
                          fontSize: 18,
                          color: AppColors.primaryContColor,
                        )
                      ],
                    ),
                    customTextFormField(
                        keyboardType: TextInputType.number,
                        controller: otpCon,
                        maxLines: 1,
                        maxLength: 4,
                        onChanged: (v) async {
                          if (v.length == 4) {
                            authApi.verifyOtpApi(
                                phoneCon.text, otpCon.text, context);
                          } else {
                            if (kDebugMode) {
                              print("not done");
                            }
                          }
                        },
                        hintText: 'Verification code',
                        hintColor: Colors.white,
                        isBottomBorderOnly: true,
                        fillColor: Colors.transparent,
                        borderSide: const BorderSide(color: Colors.white),
                        style: const TextStyle(color: Colors.white)),
                  ],
                ),
              Sizes.spaceHeight15,
              if (showContainer == false &&
                  isPhoneNumberValid == true &&
                  selectedCountryCode == "+91")
                AppBtn(
                  width: width * 0.35,
                  height: height * 0.053,
                  onTap: () {
                    if (isPhoneNumberValid) {
                      setState(() {
                        showContainer = phoneCon.text.length == 10;
                      });
                      authApi.sentOtpApi(phoneCon.text, context);
                    } else {
                      if (kDebugMode) {
                        print("Please enter a valid 10-digit phone number");
                      }
                    }
                  },
                  title: 'Send OTP',
                  titleColor: Colors.white,
                ),
              Row(
                children: [
                  Image.asset(
                    Assets.iconsEmailTab,
                    height: 30,
                    color: AppColors.primaryContColor,
                  ),
                  const SizedBox(width: 20),
                  textWidget(
                      text: 'Email',
                      fontWeight: FontWeight.w400,
                      fontSize: 18,
                      color: AppColors.whiteColor)
                ],
              ),
              customTextFormField(
                  keyboardType: TextInputType.emailAddress,
                  controller: emailCon,
                  maxLines: 1,
                  hintText: 'please input your email',
                  hintColor: Colors.white,
                  isBottomBorderOnly: true,
                  fillColor: Colors.transparent,
                  borderSide: const BorderSide(color: Colors.white),
                  style: const TextStyle(color: Colors.white)),
              Sizes.spaceHeight15,
              Row(
                children: [
                  Image.asset(
                    Assets.iconsPassword,
                    height: 30,
                    color: AppColors.primaryContColor,
                  ),
                  const SizedBox(width: 20),
                  textWidget(
                      text: 'Set password',
                      fontWeight: FontWeight.w400,
                      fontSize: 18,
                      color: AppColors.whiteColor)
                ],
              ),
              customTextFormField(
                  keyboardType: TextInputType.emailAddress,
                  obscureText: hideSetPassword,
                  controller: setPasswordCon,
                  maxLines: 1,
                  hintText: 'Please enter Set password',
                  hintColor: Colors.white,
                  isBottomBorderOnly: true,
                  fillColor: Colors.transparent,
                  suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          hideSetPassword = !hideSetPassword;
                        });
                      },
                      icon: Image.asset(
                          hideSetPassword
                          ? Assets.iconsEyeClose
                          : Assets.iconsEyeOpen,height: 20)),
                  borderSide: const BorderSide(color: Colors.white),
                  style: const TextStyle(color: Colors.white)),
              Sizes.spaceHeight20,
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        readAndAgreePolicy = !readAndAgreePolicy;
                      });
                    },
                    child: Container(
                        height: 20,
                        width: 20,
                        alignment: Alignment.center,
                        decoration: readAndAgreePolicy
                            ? BoxDecoration(
                                color: AppColors.greyColor,
                                border: Border.all(color: AppColors.whiteColor),
                                borderRadius:
                                    BorderRadiusDirectional.circular(50),
                              )
                            : BoxDecoration(
                                border: Border.all(color: AppColors.whiteColor),
                                borderRadius:
                                    BorderRadiusDirectional.circular(50),
                              ),
                        child: readAndAgreePolicy
                            ? const Icon(
                                Icons.check,
                                color: Colors.white,
                              )
                            : null),
                  ),
                  const SizedBox(width: 10),
                  CustomRichText(
                    textSpans: [
                      CustomTextSpan(
                        text: "I have read and agree",
                        textColor: Colors.white,
                        fontSize: 13,
                        spanTap: () {
                          setState(() {
                            readAndAgreePolicy = !readAndAgreePolicy;
                          });
                        },
                      ),
                      CustomTextSpan(
                        text: "【Privacy Agreement】",
                        textColor: AppColors.whiteColor,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        spanTap: () {},
                      ),
                    ],
                  ),
                ],
              ),
              Sizes.spaceHeight15,
              AppBtn(
                  title: 'Register',
                  fontSize: 20,
                  loading: authApi.regLoading,
                  onTap: () {
                    if (phoneCon.text.isEmpty || phoneCon.text.length != 10) {
                      Utils.flushBarErrorMessage("Enter phone number", context);
                    } else if (setPasswordCon.text.isEmpty) {
                      Utils.flushBarErrorMessage("Set your password", context);
                    } else if (emailCon.text.isEmpty) {
                      Utils.flushBarErrorMessage("Confirm your email", context);
                    } else {
                      authApi.registerApi(
                          phoneCon.text,
                          setPasswordCon.text,
                          emailCon.text,
                          referCode.text,
                          selectedCountryCode.toString(),
                          context);
                    }
                  },
                  gradient: AppColors.loginSecondaryGrad),
              Sizes.spaceHeight15,
              AppBtn(
                onTap: () {
                  Navigator.pushNamed(context, RoutesName.loginScreen);
                },
                title: "I have an account! Login",
                gradient: AppColors.unSelectedColor,
              ),
            ],
          )),
    );
  }
}

Future<String?> showCountryPicker(context) async {
  List<Data> countryList = []; // List to hold country data

  try {
    CountryRepository repo = CountryRepository();
    CountryCodeModel model = await repo.countryApi({});
    countryList = model.data ?? [];
  } catch (e) {
    if (kDebugMode) print('Error fetching countries: $e');
  }

  return await showModalBottomSheet<String>(
    context: context,
    builder: (BuildContext context) {
      return Container(
        height: 400,
        decoration: BoxDecoration(
            color: AppColors.darkColor,
            borderRadius: BorderRadius.circular(10)),
        child: ListView.builder(
          itemCount: countryList.length,
          itemBuilder: (context, index) {
            final country = countryList[index];
            return ListTile(
              title: Text(
                '${country.name} (${country.sortname})',
                style: const TextStyle(color: AppColors.whiteColor),
              ),
              subtitle: Text(
                '${country.phoneCode}',
                style: const TextStyle(color: AppColors.whiteColor),
              ),
              onTap: () {
                Navigator.pop(context, '${country.phoneCode}');
              },
            );
          },
        ),
      );
    },
  );
}
