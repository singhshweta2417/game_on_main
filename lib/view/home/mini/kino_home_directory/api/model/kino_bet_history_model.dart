class KinoBetHistoryModel {
  dynamic  id;
  dynamic  gameId;
  dynamic  gamesno;
  dynamic  amount;
  dynamic  selectedNumbers;
  dynamic  number;
  dynamic  riskLevel;
  dynamic  multiplier;
  dynamic  winAmount;

  KinoBetHistoryModel(
      {this.id,
        this.gameId,
        this.gamesno,
        this.amount,
        this.selectedNumbers,
        this.number,
        this.riskLevel,
        this.multiplier,
        this.winAmount,
      });

  KinoBetHistoryModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    gameId = json['game_id'];
    gamesno = json['games_no'];
    amount = json['amount'];
    selectedNumbers = json['selected_numbers'];
    number = json['number'];
    riskLevel = json['risk_level'];
    multiplier = json['multiplier'];
    winAmount = json['win_amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> kinoBetHistoryModel = <String, dynamic>{};
    kinoBetHistoryModel['id'] = id;

    kinoBetHistoryModel['game_id'] = gameId;
    kinoBetHistoryModel['games_no'] = gamesno;
    kinoBetHistoryModel['amount'] = amount;
    kinoBetHistoryModel['selected_numbers'] = selectedNumbers;
    kinoBetHistoryModel['number'] = number;
    kinoBetHistoryModel['risk_level'] = riskLevel;
    kinoBetHistoryModel['multiplier'] = multiplier;
    kinoBetHistoryModel['win_amount'] = winAmount;

    return kinoBetHistoryModel;
  }
}
