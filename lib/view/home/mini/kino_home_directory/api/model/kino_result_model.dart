class KinoResultModel {
  dynamic id;
  dynamic userId;
  dynamic gameId;
  dynamic gamesno;
  dynamic number;
  dynamic status;
  dynamic createdAt;
  dynamic updatedAt;
  dynamic gameName;
  dynamic gameNumber;
  dynamic gameGameid;
  dynamic gameSettingName;

  KinoResultModel(
      {this.id,
        this.userId,
        this.gameId,
        this.gamesno,
        this.number,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.gameName,
        this.gameNumber,
        this.gameGameid,
        this.gameSettingName});

  KinoResultModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    gameId = json['game_id'];
    gamesno = json['games_no'];
    number = json['number'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    gameName = json['game_name'];
    gameNumber = json['game_number'];
    gameGameid = json['game_gameid'];
    gameSettingName = json['game_setting_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> kinoResultModel = <String, dynamic>{};
    kinoResultModel['id'] = id;
    kinoResultModel['user_id'] = userId;
    kinoResultModel['game_id'] = gameId;
    kinoResultModel['games_no'] = gamesno;
    kinoResultModel['number'] = number;
    kinoResultModel['status'] = status;
    kinoResultModel['created_at'] = createdAt;
    kinoResultModel['updated_at'] = updatedAt;
    kinoResultModel['game_name'] = gameName;
    kinoResultModel['game_number'] = gameNumber;
    kinoResultModel['game_gameid'] = gameGameid;
    kinoResultModel['game_setting_name'] = gameSettingName;
    return kinoResultModel;
  }
}
