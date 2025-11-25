class HistoryModel {
  bool? status;
  String? message;
  List<Data>? data;

  HistoryModel({this.status, this.message, this.data});

  HistoryModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? id;
  int? amount;
  int? commission;
  int? tradeAmount;
  int? winAmount;
  String? number;
  int? winNumber;
  int? gamesNo;
  int? gameId;
  int? userid;
  String? orderId;
  int? status;
  String? bets;
  String? createdAt;
  String? updatedAt;
  String? gameName;
  dynamic name;

  Data(
      {this.id,
      this.amount,
      this.commission,
      this.tradeAmount,
      this.winAmount,
      this.number,
      this.winNumber,
      this.gamesNo,
      this.gameId,
      this.userid,
      this.orderId,
      this.status,
      this.bets,
      this.createdAt,
      this.updatedAt,
      this.gameName,
      this.name});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    amount = json['amount'];
    commission = json['commission'];
    tradeAmount = json['trade_amount'];
    winAmount = json['win_amount'];
    number = json['number'];
    winNumber = json['win_number'];
    gamesNo = json['games_no'];
    gameId = json['game_id'];
    userid = json['userid'];
    orderId = json['order_id'];
    status = json['status'];
    bets = json['bets'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    gameName = json['game_name'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['amount'] = amount;
    data['commission'] = commission;
    data['trade_amount'] = tradeAmount;
    data['win_amount'] = winAmount;
    data['number'] = number;
    data['win_number'] = winNumber;
    data['games_no'] = gamesNo;
    data['game_id'] = gameId;
    data['userid'] = userid;
    data['order_id'] = orderId;
    data['status'] = status;
    data['bets'] = bets;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['game_name'] = gameName;
    data['name'] = name;
    return data;
  }
}
