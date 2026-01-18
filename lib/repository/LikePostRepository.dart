import 'package:dio/dio.dart';
import 'package:social_network_mobile/services/JWTService.dart';

class LikePostRepository {
  Future<int> likedOrDislikedPost(int postId) async {
    Dio dio = Dio();
    try {
      final accessToken = await JWTService().getAccessToken();
      Response res = await dio.post(
        "http://10.0.2.2:8081/frank-api/likeposts/post/$postId",
        options: Options(headers: {"Authorization": "Bearer $accessToken"}),
      );

      if (res.statusCode == 200) {
        return res.data;
      } else {
        throw Exception('Erreur HTTP : ${res.statusCode}');
      }
    } on Exception catch (e) {
      throw Exception("Error to like a post");
    }
  }
}
