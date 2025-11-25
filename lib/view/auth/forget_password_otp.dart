import 'package:game_on/generated/assets.dart';
import 'package:game_on/res/aap_colors.dart';
import 'package:game_on/res/components/app_bar.dart';
import 'package:game_on/res/components/app_btn.dart';
import 'package:game_on/res/components/text_field.dart';
import 'package:flutter/material.dart';
import 'package:game_on/res/view_model/auth_view_model.dart';
import 'package:game_on/res/components/text_widget.dart';
import 'package:game_on/utils/utils.dart';
import 'package:provider/provider.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  bool hideSetPassword = true;
  bool hideConfirmPassword = true;
  bool rememberPass = false;

  TextEditingController phoneCon = TextEditingController();
  TextEditingController newPasswordCon = TextEditingController();
  TextEditingController confirmPasswordCon = TextEditingController();
  TextEditingController verifyCode = TextEditingController();
  TextEditingController emailCon = TextEditingController();

  bool isOtpSend = false;

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthViewModel>(context);
    return Scaffold(
        backgroundColor: AppColors.darkColor,
        appBar: GradientAppBar(
            centerTitle: true,
            title: textWidget(
                text: 'Game On',
                fontWeight: FontWeight.w600,
                fontSize: 28,
                color: AppColors.whiteColor)),
        body: ListView(
          shrinkWrap: true,
          children: [
            Container(
              decoration: const BoxDecoration(color: AppColors.darkColor),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 18.0),
                child: ListTile(
                  title: Padding(
                    padding: const EdgeInsets.only(bottom: 18.0),
                    child: textWidget(
                        text: 'Forget Password',
                        fontWeight: FontWeight.w600,
                        fontSize: 22,
                        color: AppColors.whiteColor),
                  ),
                  subtitle: textWidget(
                      text:
                      'Please retrieve/change your password through your mobile phone number or email',
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                      color: AppColors.whiteColor),
                ),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            !authProvider.isOtpVerified
                ? sendOtp(authProvider, context)
                : createNewPassword(authProvider),
          ],
        ));
  }

  Widget sendOtp(apiName, context) {
    final authProvider = Provider.of<AuthViewModel>(context);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 15, 20, 0),
          child: Row(
            children: [
              Image.asset(
                Assets.iconsPhone,
                scale: 1.5,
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
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 15, 20, 0),
          child: CustomTextField(
            onChanged: (value) {
              setState(() {}); // Rebuild when phone number changes
            },
            keyboardType: TextInputType.number,
            controller: phoneCon,
            maxLength: 10,
            hintText: 'Enter Mobile number',
            fillColor: AppColors.unSelectColor,
          ),
        ),
        if (phoneCon.text.length == 10) // Show OTP field when phone is 10 digits
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 15, 20, 0),
            child: CustomTextField(
              fillColor: AppColors.unSelectColor,
              controller: verifyCode,
              prefixIcon: const Icon(
                Icons.verified_user,
                color: Colors.red,
              ),
              maxLines: 1,
              maxLength: 4,
              hintText: 'Verification code',
              onChanged: (v) async {
                if (v.length == 4) {
                  try {
                    await authProvider.verifyOtpApi(phoneCon.text, verifyCode.text, context);

                  } catch (e) {
                    // Error will be shown by the verifyOtpApi method
                  }
                }

              },
            ),
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 15, 20, 0),
          child: AppBtn(
            onTap: () {
              if (phoneCon.text.isEmpty || phoneCon.text.length != 10) {
                Utils.flushBarErrorMessage("Enter valid phone number", context);
              } else {
                authProvider.sentOtpApi(phoneCon.text, context);
                setState(() {
                  isOtpSend = true;
                });
              }
            },
            title: isOtpSend ? "Resend Otp" : "Send Otp",
          ),
        ),
        const SizedBox(height: 5),
      ],
    );
  }

  Widget createNewPassword(apiName) {
    final authProvider = Provider.of<AuthViewModel>(context);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 15, 20, 0),
          child: Row(
            children: [
              const Icon(Icons.phone, color: Colors.red),
              const SizedBox(width: 20),
              textWidget(
                  text: 'Phone Number',
                  fontWeight: FontWeight.w400,
                  fontSize: 18,
                  color: AppColors.whiteColor)
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 15, 20, 0),
          child: CustomTextField(
            controller: phoneCon,
            enabled: false, // Make it read-only
            maxLines: 1,
            hintText: 'Phone number',
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 15, 20, 0),
          child: Row(
            children: [
              const Icon(Icons.lock, color: Colors.red),
              const SizedBox(width: 20),
              textWidget(
                  text: 'New Password',
                  fontWeight: FontWeight.w400,
                  fontSize: 18,
                  color: AppColors.whiteColor)
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 15, 20, 0),
          child: CustomTextField(
            obscureText: hideSetPassword,
            controller: newPasswordCon,
            maxLines: 1,
            hintText: 'New password',
            suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    hideSetPassword = !hideSetPassword;
                  });
                },
                icon: Image.asset(hideSetPassword
                    ? Assets.iconsEyeClose
                    : Assets.iconsEyeOpen)),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 15, 20, 0),
          child: Row(
            children: [
              const Icon(Icons.lock, color: Colors.red),
              const SizedBox(width: 20),
              textWidget(
                  text: 'Confirm New Password',
                  fontWeight: FontWeight.w400,
                  fontSize: 18,
                  color: AppColors.whiteColor)
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 15, 20, 0),
          child: CustomTextField(
            obscureText: hideConfirmPassword,
            controller: confirmPasswordCon,
            maxLines: 1,
            hintText: 'Confirm New Password',
            suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    hideConfirmPassword = !hideConfirmPassword;
                  });
                },
                icon: Image.asset(hideConfirmPassword
                    ? Assets.iconsEyeClose
                    : Assets.iconsEyeOpen)),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 15, 20, 0),
          child: AppBtn(
              title: 'Reset',
              fontSize: 20,
              onTap: () async {
                authProvider.forgetPassApi(phoneCon.text, newPasswordCon.text,
                    confirmPasswordCon.text, context);
              },
              hideBorder: true,
              gradient: AppColors.primaryGradient),
        ),
      ],
    );
  }
}