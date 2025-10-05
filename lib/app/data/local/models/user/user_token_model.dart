class UserTokenModel extends Object {
  String? _accessToken;
  String? _tokenType;
  int? _expiresIn;
  String? _jwtToken;

  UserTokenModel(
      {String? accessToken,
      String? tokenType,
      int? expiresIn,
      String? jwtToken}) {
    if (accessToken != null) {
      _accessToken = accessToken;
    }
    if (tokenType != null) {
      _tokenType = tokenType;
    }
    if (expiresIn != null) {
      _expiresIn = expiresIn;
    }

    if (jwtToken != null) {
      _jwtToken = jwtToken;
    }
  }

  String? get accessToken => _accessToken;

  set accessToken(String? accessToken) => _accessToken = accessToken;

  String? get tokenType => _tokenType;

  set tokenType(String? tokenType) => _tokenType = tokenType;

  int? get expiresIn => _expiresIn;

  set expiresIn(int? expiresIn) => _expiresIn = expiresIn;

  String? get jwtToken => _jwtToken;

  set jwtToken(String? jwtToken) => _jwtToken = jwtToken;

  UserTokenModel.fromJson(Map<String, dynamic> json) {
    _accessToken = json['access_token'];
    _tokenType = json['token_type'];
    _expiresIn = json['expires_in'];
    _jwtToken = json['jwt_token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['access_token'] = _accessToken;
    data['token_type'] = _tokenType;
    data['expires_in'] = _expiresIn;
    data['jwt_token'] = _jwtToken;

    return data;
  }
}
