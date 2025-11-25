import 'package:flutter/material.dart';
import 'package:game_on/view/home/casino/fun_target/controller/fun_target_controller.dart';

BoxDecoration getCoinDecoration(int number, FunTargetController ftc) {
  try {
    return BoxDecoration(
        shape: BoxShape.circle,
        color: ftc.bets.isEmpty
            ? Colors.transparent
            : ftc.bets.where((e) => e['number'] == number).first['amount'] == 1 ||
            ftc.bets.where((e) => e['number'] == number).first['amount']! <
                5
            ? Colors.green
            : ftc.bets.where((e) => e['number'] == number).first['amount'] == 5 ||
            ftc.bets.where((e) => e['number'] == number).first['amount']! <
                10
            ? Colors.yellow.shade700
            : ftc.bets.where((e) => e['number'] == number).first['amount'] == 10 ||
            ftc.bets
                .where((e) => e['number'] == number)
                .first['amount']! <
                50
            ? Colors.pink
            : ftc.bets.where((e) => e['number'] == number).first['amount'] == 50 ||
            ftc.bets
                .where((e) => e['number'] == number)
                .first['amount']! <
                100
            ? Colors.red
            : ftc.bets.where((e) => e['number'] == number).first['amount'] == 100 ||
            ftc.bets.where((e) => e['number'] == number).first['amount']! <
                500
            ? Colors.blue
            : ftc.bets.where((e) => e['number'] == number).first['amount'] == 500 ||
            ftc.bets.where((e) => e['number'] == number).first['amount']! <
                1000
            ? Colors.pink
            : ftc.bets.where((e) => e['number'] == number).first['amount'] == 1000 ||
            ftc.bets.where((e) => e['number'] == number).first['amount']! < 5000
            ? Colors.orange
            : Colors.purple);
  } catch (e) {
    return const BoxDecoration(
      shape: BoxShape.circle,
    );
  }
}