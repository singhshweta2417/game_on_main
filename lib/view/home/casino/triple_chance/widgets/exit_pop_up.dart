
import 'package:flutter/material.dart';
import 'package:game_on/generated/assets.dart';
import 'package:game_on/res/components/text_widget.dart';

class ExitPopUp extends StatelessWidget {
  final String title;
  final VoidCallback yes;
  final DecorationImage? image;
  const ExitPopUp({
    super.key,
    required this.title,
    required this.yes, this.image,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return AlertDialog(
        backgroundColor: Colors.transparent,
        contentPadding: const EdgeInsets.all(0),
        content: Container(
          height: height * 0.2,
          width: width * 0.5,
          decoration:  BoxDecoration(
              image: image),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              textWidget(
                  text: title,
                  fontWeight: FontWeight.w900,
                  fontSize: 18,
                  color: Colors.white,
                  textAlign: TextAlign.center),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  GestureDetector(
                      onTap: yes,
                      child: Image.asset(Assets.tripleChanceYesBtn, scale: 1.5)),
                  GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Image.asset(Assets.tripleChanceNoBtn, scale: 1.5)),
                ],
              )
            ],
          ),
        ));
  }
}
