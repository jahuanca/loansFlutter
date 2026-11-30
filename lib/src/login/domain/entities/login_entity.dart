
class LoginEntity {

  String token;
  int? idTypeUser;

  LoginEntity({
    required this.token,
    this.idTypeUser,
  });

  factory LoginEntity.fromJson(Map<String, dynamic> json) => LoginEntity(
    token: json['token'],
    idTypeUser: json['idTypeUser'],
  );

  Map<String, dynamic> toJson() => {
    'token': token,
    'idTypeUser': idTypeUser,
  };

}