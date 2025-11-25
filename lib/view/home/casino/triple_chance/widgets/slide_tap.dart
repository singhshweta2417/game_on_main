import 'package:flutter/material.dart';
import 'package:game_on/generated/assets.dart';
import 'package:game_on/main.dart';
import 'package:game_on/view/home/mini/titli_kabootar/res/app_constant.dart';

class SlideTap extends StatelessWidget {
  const SlideTap({
    super.key,
    required this.title,
    required this.play,
    required this.win,
    required this.reversIcon,
    required this.onTap,
  });

  final String title;
  final String play;
  final String win;
  final bool reversIcon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin:  EdgeInsets.symmetric(horizontal: width*0.02,vertical: height*0.001),
        padding: EdgeInsets.symmetric(horizontal: width*0.05,vertical: height*0.001),
          decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage(Assets.tripleChanceTSlideBgNew),
                  fit: BoxFit.fill)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: height * 0.02,
                    fontFamily: 'roboto_lite'),
              ),
              RotatedBox(
                  quarterTurns: 1,
                  child: !reversIcon
                      ? Image.asset(
                          Assets.tripleChancePlay,
                          color: Colors.green,
                          scale: AppConstant.trChSlidePlayIcon,
                        )
                      : RotatedBox(
                          quarterTurns: 2,
                          child: Image.asset(
                            Assets.tripleChancePlay,
                            color: Colors.yellow,
                            scale: AppConstant.trChSlidePlayIcon,
                          ))),
              Container(
                height: height * 0.03,
                width: width * 0.2,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: const Color(0xff620000),
                ),
                child: Text(
                  'PLAY : $play',
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: height * 0.02,
                      fontFamily: 'roboto_lite'),
                ),
              ),
              Container(
                margin: EdgeInsets.symmetric(horizontal: width*0.02),
                height: height * 0.03,
                width: width * 0.2,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: const Color(0xff620000),
                ),
                child: Text(
                  'WIN : $win',
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: height * 0.02,
                      fontFamily: 'roboto_lite'),
                ),
              ),
            ],
          )),
    );
  }
}
