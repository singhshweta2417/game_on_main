import 'dart:math';
import 'package:flutter/material.dart';
import 'package:game_on/generated/assets.dart';
import 'package:game_on/main.dart';
import 'package:game_on/view/home/rummy/call_break/res/app_constant.dart';
import 'package:game_on/view/home/rummy/call_break/res/const_text.dart';

import '../../res/app_color.dart';

class PlayerCard extends StatefulWidget {
  final String? imagePath;
  final String? playerName;
  final String? bid;
  final Color? boxColor;
  final void Function()? onTap;
  final bool startTimer;
  final int? remainingDuration;


  const PlayerCard({
    super.key,
     this.imagePath,
     this.playerName,
    this.boxColor = Colors.yellow, this.onTap, this.startTimer =false, this.bid, this.remainingDuration,
  });

  @override
  State<PlayerCard> createState() => _PlayerCardState();
}

 class _PlayerCardState extends State<PlayerCard> {
  @override
  Widget build(BuildContext context) {
    double progress = 1.0;
    if (widget.startTimer && widget.remainingDuration != null) {
      final remaining = widget.remainingDuration!;
      progress = remaining / 20;
    }

    return Column(
      children: [
        GestureDetector(
          onTap: widget.onTap,
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (widget.startTimer)
                  SizedBox(
                    height: screenHeight * 0.09,
                    width: screenHeight * 0.09,
                    child: CustomPaint(
                      painter: CircularCountdownPainter(
                        progress: progress,
                      ),
                    ),
                  ),
              Container(
                height: screenHeight*0.08,
                width:  screenHeight*0.08,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(image: AssetImage(widget.imagePath??Assets.imagePerson6)),
                    border: Border.all(color: AppColor.white,width: 3)
                ),

              ),
            ],
          ),
        ),
        AppConstant.spaceHeight3,
        Container(
          alignment: Alignment.bottomCenter,
          height: screenHeight*0.054,
          width: screenWidth*0.18,
          decoration: BoxDecoration(
              color: widget.boxColor,
              borderRadius: BorderRadius.circular(5)
          ),
          child:Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppConstant.spaceHeight2,
              elementsBold(text:widget.playerName??"",maxLines: 1,textAlign: TextAlign.center,),
              Container(
                alignment: Alignment.bottomCenter,
                height: screenHeight*0.025,
                decoration: const BoxDecoration(
                    color: AppColor.darkGreen,
                    border: Border(top: BorderSide(color: AppColor.white,width: 0.5)),
                    borderRadius: BorderRadius.only(bottomRight: Radius.circular(5),bottomLeft: Radius.circular(5))
                ),
                child: FittedBox(child: elementsBold(text: widget.bid.toString())),
              )
            ],
          ) ,
        ),
      ],
    );
  }
}
class CircularCountdownPainter extends CustomPainter {
  final double progress;

  CircularCountdownPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    final basePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5;

    final progressPaint = Paint()
      ..color = Colors.red
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;

    final startAngle = -pi / 2;
    final sweepAngle = 2 * pi * progress;

    // Draw background (white)
    canvas.drawArc(rect, 0, 2 * pi, false, basePaint);

    // Draw progress (green)
    canvas.drawArc(rect, startAngle, sweepAngle, false, progressPaint);
  }

  @override
  bool shouldRepaint(CircularCountdownPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}