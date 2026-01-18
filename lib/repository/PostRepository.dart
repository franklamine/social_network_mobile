import 'package:dio/dio.dart';
import 'package:social_network_mobile/modele/PostModele.dart';
import 'package:social_network_mobile/services/JWTService.dart';

class PostRepository {
  Future<List<PostModele>> getAllPost() async {
    Dio dio = Dio();
    try {
      final accessToken = await JWTService().getAccessToken();
      Response response = await dio.get(
        "http://10.0.2.2:8081/frank-api/publications",
        options: Options(headers: {"Authorization": "Bearer $accessToken"}),
      );
      if (response.statusCode == 200) {
        List<PostModele> posts = (response.data as List)
            .map((post) => PostModele.fromJson(post))
            .toList();
        return posts;
      } else {
        throw Exception('Erreur HTTP : ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error to load posts try later');
    }
  }
}
