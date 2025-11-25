class TripleChanceHistoryModel {
  String? message;
  bool? success;
  int? resultCount;
  List<HistoryTriplechance>? historyTriplechance;

  TripleChanceHistoryModel(
      {this.message, this.success, this.resultCount, this.historyTriplechance});

  TripleChanceHistoryModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    success = json['success'];
    resultCount = json['result_count'];
    if (json['history_triplechance'] != null) {
      historyTriplechance = <HistoryTriplechance>[];
      json['history_triplechance'].forEach((v) {
        historyTriplechance!.add(HistoryTriplechance.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['success'] = success;
    data['result_count'] = resultCount;
    if (historyTriplechance != null) {
      data['history_triplechance'] =
          historyTriplechance!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class HistoryTriplechance {
  int? id;
  int? userId;
  int? gamesNo;
  int? gameId;
  int? amount;
  int? wheelNo;
  int? winAmount;
  int? winNumber;
  int? status;
  String? createdAt;
  String? updatedAt;

  HistoryTriplechance(
      {this.id,
        this.userId,
        this.gamesNo,
        this.gameId,
        this.amount,
        this.wheelNo,
        this.winAmount,
        this.winNumber,
        this.status,
        this.createdAt,
        this.updatedAt});

  HistoryTriplechance.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    gamesNo = json['games_no'];
    gameId = json['game_id'];
    amount = json['amount'];
    wheelNo = json['wheel_no'];
    winAmount = json['win_amount'];
    winNumber = json['win_number'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['games_no'] = gamesNo;
    data['game_id'] = gameId;
    data['amount'] = amount;
    data['wheel_no'] = wheelNo;
    data['win_amount'] = winAmount;
    data['win_number'] = winNumber;
    data['status'] = status;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
