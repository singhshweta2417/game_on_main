import 'package:flutter/material.dart';
import 'package:game_on/main.dart';
import 'package:game_on/view/home/mini/titli_kabootar/res/app_constant.dart';
import 'package:provider/provider.dart';
import '../controller/spin_controller.dart';

class SpinCoinList extends StatefulWidget {
  const SpinCoinList({super.key});

  @override
  State<SpinCoinList> createState() => _SpinCoinListState();
}

class _SpinCoinListState extends State<SpinCoinList> {
  @override
  Widget build(BuildContext context) {
    return Consumer<SpinController>(builder: (context, stc, child) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(stc.coinSpinList.length, (i) {
          return GestureDetector(
            onTap: () {
              stc.selectIndex(i, stc.coinSpinList[i].value);
            },
            child: Container(
              height: height * 0.05,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: stc.selectedIndex == i
                      ? const Color(0xff3df821)
                      : Colors.transparent),
              child: Container(
                height: height * 0.04,
                width: height * 0.04,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: AssetImage(
                        stc.coinSpinList[i].image,
                      ),
                      fit: BoxFit.fill,
                    )),
                child: Text(
                  stc.coinSpinList[i].value.toString(),
                  style:  TextStyle(
                      fontSize: AppConstant.luckyCoinFont,
                      fontFamily: 'roboto_slab_bl',
                      fontWeight: FontWeight.bold),
                ),
              ),
            )
          );
        }),
      );
    });
  }
}
