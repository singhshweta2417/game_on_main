import 'package:flutter/material.dart';
import 'package:game_on/generated/assets.dart';
import 'package:game_on/main.dart';
import 'package:game_on/view/home/mini/titli_kabootar/res/app_constant.dart';


class Lucky12Btn extends StatelessWidget {

  const Lucky12Btn({
    super.key,
    required this.title,
    required this.onTap,
    this.fontSize,
    this.heights,
    this.widths,
  });
  final String title;
  final VoidCallback onTap;
  final double? fontSize;
  final double? heights;
  final double? widths;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height:heights??height * 0.045,
        width:widths??width * 0.2,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage(Assets.lucky16LBtn), fit: BoxFit.fill),
        ),
        child: Text(
          title,
          style:  TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold, fontSize: fontSize??AppConstant.luckyBtnFont),
        ),
      ),
    );
  }
}