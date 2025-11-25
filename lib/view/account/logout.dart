
import 'package:game_on/main.dart';
import 'package:game_on/res/aap_colors.dart';
import 'package:game_on/res/components/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:game_on/res/view_model/user_view_model.dart';
import 'package:game_on/utils/routes/routes_name.dart';
import 'package:provider/provider.dart';

class Logout extends StatefulWidget {
  const Logout({super.key});

  @override
  State<Logout> createState() => _LogoutState();
}


class _LogoutState extends State<Logout> {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Container(
        color: AppColors.contLightColor,
        height: height * 0.3,
        width: width,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            const CircleAvatar(
              child: Icon(Icons.question_mark_rounded),
            ),
            Text("Do you want to logout?",
                style: TextStyle(
                    color: AppColors.whiteColor,
                    fontSize: width * 0.06,
                    fontWeight: FontWeight.bold)),
            SizedBox(height: height / 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    height: height * 0.06,
                    width: width * 0.28,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.whiteColor)),
                    child: Center(
                      child: textWidget(
                          text: "Cancel",
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                          color: AppColors.whiteColor),
                    ),
                  ),
                ),
                InkWell(
                  onTap: () async {
                    final userPref =
                        Provider.of<UserViewModel>(context, listen: false);
                    userPref.remove();
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      RoutesName.loginScreen,
                      (Route<dynamic> route) => false,
                    );
                    // SharedPreferences prefs = await SharedPreferences.getInstance();
                    // prefs.remove('token');
                    // Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>const LoginScreen()));
                  },
                  child: Container(
                    height: height * 0.06,
                    width: width * 0.28,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        gradient: AppColors.loginSecondaryGrad),
                    child: Center(
                      child: textWidget(
                          text: "Confirm",
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                          color: AppColors.whiteColor),
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
