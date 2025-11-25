import 'package:flutter/material.dart';
import 'package:game_on/main.dart';
import 'package:game_on/res/aap_colors.dart';
import 'package:game_on/res/components/text_widget.dart';
import 'package:game_on/view/home/mini/titli_kabootar/controller/controller.dart';
import 'package:provider/provider.dart';

class CoinList extends StatelessWidget {
  const CoinList({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TitliController>(builder: (context, tc, child) {
      return Container(
        width: width * 0.82,
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          border: Border.all(color: AppColors.golden),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            tc.coinList.length,
            (index) => GestureDetector(
              onTap: () {
                tc.setResetOne(false);
                tc.chipSelectIndex(index, tc.coinList[index].value);
              },
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: width * 0.01, vertical: height * 0.006),
                child: CircleAvatar(
                    radius: tc.selectedIndex == index && tc.resetOne == false
                        ? 16
                        : 14,
                    backgroundImage: AssetImage(tc.coinList[index].image),
                    child: textWidget(
                      text: tc.coinList[index].value.toString(),
                      fontSize: 8,
                      color: AppColors.white,
                      fontWeight: FontWeight.bold,
                    )),
              ),
            ),
          ),
        ),
      );
    });
  }
}
