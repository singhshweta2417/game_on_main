import 'package:flutter/material.dart';
import 'package:game_on/main.dart';
import 'package:game_on/view/home/casino/lucky_card_16/controller/lucky_16_controller.dart';
import 'package:game_on/view/home/mini/titli_kabootar/res/app_constant.dart';
import 'package:provider/provider.dart';

class Lucky16CoinList extends StatelessWidget {
  const Lucky16CoinList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<Lucky16Controller>(builder: (context, l16c, child) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(
          l16c.coinList.length,
          (index) => GestureDetector(
            onTap: () {
              l16c.selectIndex(index, l16c.coinList[index].value);
            },
            child: Container(
              margin: EdgeInsets.symmetric(
                  horizontal: width * 0.015, vertical: height * 0.002),
              height: height * 0.04,
              width: height * 0.04,
              decoration: BoxDecoration(
                border: Border.all(
                    width: 1.5,
                    color: l16c.selectedIndex == index
                        ? Colors.yellow
                        : Colors.transparent),
                shape: BoxShape.circle,
              ),
              child: Container(
                height: height * 0.055,
                width: height * 0.055,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                        image: AssetImage(l16c.coinList[index].image))),
                child: Text(
                  l16c.coinList[index].value.toString(),
                  style: TextStyle(
                      fontSize: AppConstant.luckyCoinFont,
                      fontFamily: 'dangrek',
                      fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}
