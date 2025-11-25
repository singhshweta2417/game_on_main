import 'package:game_on/generated/assets.dart';
import 'package:game_on/main.dart';
import 'package:game_on/res/aap_colors.dart';
import 'package:game_on/res/components/app_bar.dart';
import 'package:game_on/res/components/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:game_on/view/account/about_us_screen/about_new.dart';

class Aboutus extends StatefulWidget {
  const Aboutus({super.key});

  @override
  State<Aboutus> createState() => _AboutusState();
}

class _AboutusState extends State<Aboutus> {

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      backgroundColor: AppColors.darkColor,
      appBar: GradientAppBar(
          leading: Padding(
            padding: const EdgeInsets.fromLTRB(15, 5, 5, 5),
            child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: const Icon(
                  Icons.arrow_back_ios_new_sharp,
                  color: Colors.white,
                )),
          ),
          centerTitle: true,
          title: textWidget(
            text: 'About Us',
            fontWeight: FontWeight.w900,
            fontSize: 20,
            color: AppColors.whiteColor,
          ),
          gradient: AppColors.unSelectedColor),
      body: Column(
        children: [
          Container(
            height: height * 0.2,
            width: width,
            decoration: const BoxDecoration(
              gradient: AppColors.unSelectedColor,
              image: DecorationImage(
                image: AssetImage(Assets.imagesAboutus),
                fit: BoxFit.contain,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 15),
            child: Column(
              children: [
                ListTile(
                  leading: Image.asset(
                    Assets.iconsAboutus,
                    height: height * 0.05,
                  ),
                  title: textWidget(
                    text: 'About Us',
                    fontWeight: FontWeight.w900,
                    fontSize: 15,
                    color: AppColors.whiteColor,
                  ),
                  trailing: IconButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const AboutNewPage(
                                  name: "About Us", type: "1")));
                    },
                    icon: const Icon(
                      Icons.arrow_forward_ios_sharp,
                      color: AppColors.whiteColor,
                      size: 15,
                    ),
                  ),
                ),
                const Divider(
                  thickness: 0.5,
                  color: AppColors.whiteColor,
                  endIndent: 20,
                  indent: 20,
                ),
                ListTile(
                  leading: Image.asset(
                    Assets.iconsPrivacy,
                    height: height * 0.05,
                  ),
                  title: textWidget(
                    text: 'Confidentiality Agreement',
                    fontWeight: FontWeight.w900,
                    fontSize: 15,
                    color: AppColors.whiteColor,
                  ),
                  trailing: IconButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const AboutNewPage(
                                  name: "Confidentiality Agreement",
                                  type: "5")));
                    },
                    icon: const Icon(
                      Icons.arrow_forward_ios_sharp,
                      color: AppColors.whiteColor,
                      size: 15,
                    ),
                  ),
                ),
                const Divider(
                  thickness: 0.5,
                  color: AppColors.whiteColor,
                  endIndent: 20,
                  indent: 20,
                ),
                ListTile(
                  leading: Image.asset(
                    Assets.iconsRisk,
                    height: height * 0.05,
                  ),
                  title: textWidget(
                    text: 'Risk Disclosure Agreement',
                    fontWeight: FontWeight.w900,
                    fontSize: 15,
                    color: AppColors.whiteColor,
                  ),
                  trailing: IconButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const AboutNewPage(
                                  name: "Risk Disclosure Agreement",
                                  type: "6")));
                    },
                    icon: const Icon(
                      Icons.arrow_forward_ios_sharp,
                      color: AppColors.whiteColor,
                      size: 15,
                    ),
                  ),
                ),
                const Divider(
                  thickness: 0.5,
                  color: AppColors.whiteColor,
                  endIndent: 20,
                  indent: 20,
                ),
                ListTile(
                  leading: Image.asset(
                    Assets.iconsBigGuide,
                    height: height * 0.05,
                  ),
                  title: textWidget(
                    text: 'Terms & Condition',
                    fontWeight: FontWeight.w900,
                    fontSize: 15,
                    color: AppColors.whiteColor,
                  ),
                  trailing: IconButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const AboutNewPage(
                                  name: "Terms & Condition", type: "2")));
                    },
                    icon: const Icon(
                      Icons.arrow_forward_ios_sharp,
                      color: AppColors.whiteColor,
                      size: 15,
                    ),
                  ),
                ),
                const Divider(
                  thickness: 0.5,
                  color: AppColors.whiteColor,
                  endIndent: 20,
                  indent: 20,
                ),
                ListTile(
                  leading: Image.asset(
                    Assets.iconsRisk,
                    height: height * 0.05,
                  ),
                  title: textWidget(
                    text: 'game_on FAQs',
                    fontWeight: FontWeight.w900,
                    fontSize: 15,
                    color: AppColors.whiteColor,
                  ),
                  trailing: IconButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const AboutNewPage(
                                  name: "game_on FAQs", type: "7")));
                    },
                    icon: const Icon(
                      Icons.arrow_forward_ios_sharp,
                      color: AppColors.whiteColor,
                      size: 15,
                    ),
                  ),
                ),
                const Divider(
                  thickness: 0.5,
                  color: AppColors.whiteColor,
                  endIndent: 20,
                  indent: 20,
                ),
              ],
            ),
          )
        ],
      ),
    ));
  }

}
