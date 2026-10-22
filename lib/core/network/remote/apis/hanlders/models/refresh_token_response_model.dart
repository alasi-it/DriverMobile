class RefreshTokenResponseModel {
  final String? token;
  final String? refreshToken;
  final DateTime? refreshTokenExpiration;

  RefreshTokenResponseModel({
    this.token,
    this.refreshToken,
    this.refreshTokenExpiration,
  });

  factory RefreshTokenResponseModel.fromMap(Map<String, dynamic> json) {
    return RefreshTokenResponseModel(
      token: json['token'],
      refreshToken: json['refreshToken'],
      refreshTokenExpiration: json['refreshTokenExpiration'] != null
          ? DateTime.tryParse(json['refreshTokenExpiration'])
          : null,
    );
  }

  bool get hasToken => token != null && token!.isNotEmpty;

  bool get hasRefreshToken => refreshToken != null && refreshToken!.isNotEmpty;
}
