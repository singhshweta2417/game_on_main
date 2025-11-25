class GameOnResult {
  int? status;
  String? message;
  int? winAmount;
  int? lossAmount;
  List<Data>? data;

  GameOnResult(
      {this.status, this.message, this.winAmount, this.lossAmount, this.data});

  GameOnResult.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    winAmount = json['win_amount'];
    lossAmount = json['loss_amount'];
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
    data['win_amount'] = winAmount;
    data['loss_amount'] = lossAmount;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? id;
  int? gameId;
  int? gamesNo;
  String? number;
  int? status;
  String? createdAt;
  String? updatedAt;
  String? gameName;
  int? gameNumber;
  int? gameGameid;
  String? gameSettingName;
  int? winAmount;
  int? lossAmount;

  Data(
      {this.id,
      this.gameId,
      this.gamesNo,
      this.number,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.gameName,
      this.gameNumber,
      this.gameGameid,
      this.gameSettingName,
      this.winAmount,
      this.lossAmount});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    gameId = json['game_id'];
    gamesNo = json['games_no'];
    number = json['number'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    gameName = json['game_name'];
    gameNumber = json['game_number'];
    gameGameid = json['game_gameid'];
    gameSettingName = json['game_setting_name'];
    winAmount = json['win_amount'];
    lossAmount = json['loss_amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['game_id'] = gameId;
    data['games_no'] = gamesNo;
    data['number'] = number;
    data['status'] = status;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['game_name'] = gameName;
    data['game_number'] = gameNumber;
    data['game_gameid'] = gameGameid;
    data['game_setting_name'] = gameSettingName;
    data['win_amount'] = winAmount;
    data['loss_amount'] = lossAmount;
    return data;
  }
}
