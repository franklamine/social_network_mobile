import 'package:dio/dio.dart';
import 'package:social_network_mobile/modele/UserConnectedModel.dart';
import 'package:social_network_mobile/services/JWTService.dart';

class UserRepository {
  Future<UserConnectedModel> getConnectedUser() async {
    Dio dio = Dio();
    try {
      final accessToken = await JWTService().getAccessToken();
      Response res = await dio.get(
        "http://10.0.2.2:8081/frank-api/utilisateurs/connected",
        options: Options(headers: {"Authorization": "Bearer $accessToken"}),
      );
      if (res.statusCode == 200) {
        return UserConnectedModel.fromJson(res.data);
      } else {
        throw Exception('Error HTTP : ${res.statusCode}');
      }
    } on Exception catch (e) {
      throw Exception('Error to get connected user');
    }
  }
}
