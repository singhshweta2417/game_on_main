import 'package:flutter/material.dart';
import 'package:game_on/generated/assets.dart';
import 'package:game_on/main.dart';
import 'package:game_on/res/components/text_widget.dart';
import 'package:game_on/res/orientation.dart';
import 'package:game_on/view/bottom/bottom_nav_bar.dart';
import 'package:game_on/view/home/mini/titli_kabootar/res/font_size.dart';
import 'package:game_on/view/home/mini/titli_kabootar/res/sound.dart';

class ExitTitliGame extends StatelessWidget {
  const ExitTitliGame({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        margin: EdgeInsets.symmetric(
            horizontal: width * 0.15, vertical: height * 0.4),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            image: const DecorationImage(
                image: AssetImage(Assets.imagesBlackHisBox), fit: BoxFit.fill)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
                width: width * 0.5,
                child: textWidget(
                  text: "Are you sure you want to exit this game",
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                )),
            spaceHeight25,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: textWidget(
                      text: "Cancel",
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    )),
                InkWell(
                    onTap: () {
                      Audio.audioPlayers.stop();
                      OrientationPortraitUtil.setPortraitOrientation();
                      NavigateToBottom.navigateToHome(context);
                      Audio.audioPlayers.stop();
                    },
                    child: textWidget(
                        text: "Yes",
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.bold)),
              ],
            )
          ],
        ),
      ),
    );
  }
}
