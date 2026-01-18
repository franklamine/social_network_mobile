import 'package:dio/dio.dart';
import 'package:social_network_mobile/services/JWTService.dart';

class LogoutRepository {
  Future<String> logout() async {
    Dio dio = Dio();
    try {
      final refresToken = await JWTService().getRefreshToken();
      Response res = await dio.post(
        "http://10.0.2.2:8081/frank-api/utilisateurs/deconnexion",
        data: {"token": refresToken},
      );
      if (res.statusCode == 200) {
        await JWTService().clearTokens();
        return res.data;
      } else {
        throw Exception("Error during logout");
      }
    } on Exception catch (e) {
      throw Exception("Error during logout");
    }
  }

}
