import 'package:flutter/material.dart';
import 'package:game_on/generated/assets.dart';
import 'package:game_on/main.dart';
import 'package:game_on/view/home/casino/triple_chance/controller/triple_chance_controller.dart';
import 'package:provider/provider.dart';

class DoubleBetGrid extends StatelessWidget {
  const DoubleBetGrid({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<TripleChanceController>(builder: (context, tcc, child) {
      return Container(
        height: height * 0.47,
        width: width,
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage(Assets.tripleChanceDoubleSlideBg),
                fit: BoxFit.fill)),
        child: Row(
          children: [
            SizedBox(
              height: height * 0.4,
              width: width * 0.08,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(
                    10,
                    (index) => GestureDetector(
                          onTap: () {
                            if (tcc.addTripleChanceBets.isEmpty &&
                                tcc.resetOne == true) {
                              tcc.setResetOne(false);
                            }
                            tcc.doubleRowAddBets(
                                index, tcc.selectedValue, 2, context);
                          },
                          child: Container(
                            height: height * 0.03,
                            decoration: const BoxDecoration(
                                image: DecorationImage(
                                    image: AssetImage(
                                        Assets.tripleChanceSHBtnBg))),
                          ),
                        )),
              ),
            ),
            Column(
              children: [
                SizedBox(height: height * 0.035),
                Container(
                  width: width * 0.83,
                  height: height * 0.4,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(width: 2, color: Colors.yellow)),
                  child: GridView.builder(
                    padding: const EdgeInsets.all(1.5),
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 10,
                        mainAxisExtent: height * 0.038,
                        crossAxisSpacing: 1,
                        mainAxisSpacing: 1),
                    itemCount: 100,
                    itemBuilder: (context, index) {
                      int row = index ~/ 10;
                      int column = index % 10;
                      Color color = tcc.colors[(row + column) % 2];
                      return GestureDetector(
                        onTap: () {
                          if (tcc.addTripleChanceBets.isEmpty &&
                              tcc.resetOne == true) {
                            tcc.setResetOne(false);
                          }
                          tcc.singleAddBet(index.toString().padLeft(2, '0'),
                              tcc.selectedValue, 2, context);
                        },
                        child: Container(
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(2),
                              image: tcc.addTripleChanceBets.isNotEmpty &&
                                      tcc.addTripleChanceBets
                                          .where((value) =>
                                              value["game_id"] ==
                                              index.toString().padLeft(2, '0'))
                                          .isNotEmpty
                                  ? const DecorationImage(
                                      image:
                                          AssetImage(Assets.tripleChanceBetBg),
                                      fit: BoxFit.fill)
                                  : null,
                              color: tcc.addTripleChanceBets.isEmpty ||
                                      tcc.addTripleChanceBets
                                          .where((value) =>
                                              value["game_id"] ==
                                              index.toString().padLeft(2, '0'))
                                          .isEmpty
                                  ? color
                                  : null,
                            ),
                            child: tcc.addTripleChanceBets.isEmpty ||
                                    tcc.addTripleChanceBets
                                        .where((value) =>
                                            value["game_id"] ==
                                            index.toString().padLeft(2, '0'))
                                        .isEmpty
                                ? Text(
                                    index.toString().padLeft(2, '0'),
                                    style: const TextStyle(
                                        color: Colors.black,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold),
                                  )
                                : Column(
                                    children: [
                                      Container(
                                        height: height * 0.02,
                                        alignment: Alignment.center,
                                        child: Text(
                                          index.toString().padLeft(2, '0'),
                                          style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 9,
                                              fontWeight: FontWeight.bold,
                                              fontFamily: "roboto_bl"),
                                        ),
                                      ),
                                      Expanded(
                                        child: Container(
                                          alignment: Alignment.center,
                                          child: Text(
                                            tcc.addTripleChanceBets
                                                .where((e) =>
                                                    e['game_id'] ==
                                                    index
                                                        .toString()
                                                        .padLeft(2, '0'))
                                                .first["amount"]
                                                .toString(),
                                            style: const TextStyle(
                                              color: Colors.black,
                                              fontSize: 9,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      )
                                    ],
                                  )),
                      );
                    },
                  ),
                ),
                SizedBox(
                  width: width * 0.83,
                  height: height * 0.025,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(
                        10,
                        (index) => GestureDetector(
                              onTap: () {
                                if (tcc.addTripleChanceBets.isEmpty &&
                                    tcc.resetOne == true) {
                                  tcc.setResetOne(false);
                                }
                                tcc.doubleColumnAddBets(
                                    index, tcc.selectedValue, 2, context);
                              },
                              child: Container(
                                width: width * 0.07,
                                decoration: const BoxDecoration(
                                    image: DecorationImage(
                                        image: AssetImage(
                                            Assets.tripleChanceSBtnBg),
                                        fit: BoxFit.fill)),
                              ),
                            )),
                  ),
                ),
                SizedBox(height: height * 0.01),
              ],
            ),
            Container(
              width: width * 0.08,
              height: height * 0.40,
              decoration: const BoxDecoration(),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(
                    tcc.commonListAll.length,
                    (index) => GestureDetector(
                          onTap: () {
                            tcc.setRenD(index);
                            tcc.randomDoubleBets(tcc.commonListAll[index],
                                tcc.selectedValue, 2, context);
                          },
                          child: Container(
                            alignment: Alignment.center,
                            height: height * 0.05,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(2),
                              color: tcc.ranDoubleTrackList.isNotEmpty &&
                                      tcc.selectRenDouble == index
                                  ? const Color(0xfffeb400)
                                  : const Color(0xffc30c09),
                            ),
                            child: Text(
                              tcc.commonListAll[index].toString(),
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        )),
              ),
            ),
          ],
        ),
      );
    });
  }
}
