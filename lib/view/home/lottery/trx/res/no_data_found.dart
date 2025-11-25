import 'package:flutter/material.dart';
import 'package:game_on/generated/assets.dart';
import 'package:game_on/main.dart';
import 'package:game_on/res/aap_colors.dart';
import '../../../../../res/components/text_widget.dart';

class NotFoundData extends StatelessWidget {
  const NotFoundData({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          height: height * 0.15,
          width: width * 0.5,
          decoration: const BoxDecoration(
            image: DecorationImage(image:AssetImage(Assets.imagesNoDataAvailable),fit: BoxFit.fill)
          ),
        ),
        textWidget(
            text: "Data not found",
            fontWeight: FontWeight.w700,
            fontSize: 15,
            color: AppColors.black)
      ],
    );
  }
}
