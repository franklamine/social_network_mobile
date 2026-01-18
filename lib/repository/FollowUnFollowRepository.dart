import 'package:dio/dio.dart';

import '../services/JWTService.dart';

class FollowUnFollowRepository {
  Future<int> followUser(int idUser) async {
    Dio dio = Dio();
    try {
      final accessToken = await JWTService().getAccessToken();
      Response response = await dio.post(
        "http://10.0.2.2:8081/frank-api/utilisateurs/$idUser/follow",
        options: Options(headers: {"Authorization": "Bearer $accessToken"}),
      );
      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw Exception('Erreur HTTP : ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error to follow user');
    }
  }

  Future<int> unFollowUser(int idUser) async {
    Dio dio = Dio();
    try {
      final accessToken = await JWTService().getAccessToken();
      Response response = await dio.post(
        "http://10.0.2.2:8081/frank-api/utilisateurs/$idUser/unfollow",
        options: Options(headers: {"Authorization": "Bearer $accessToken"}),
      );
      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw Exception('Erreur HTTP : ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error to unfollow user');
    }
  }
}
