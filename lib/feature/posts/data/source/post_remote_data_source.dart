import 'package:dio/dio.dart';
import 'package:state_practice_flutter/feature/posts/data/model/post_model.dart';

class PostRemoteDataSource {
  final Dio dio;

  PostRemoteDataSource({required this.dio});

  Future<List<PostModel>> fetchPosts() async {
    final response = await dio.get(
      "https://jsonplaceholder.typicode.com/posts",
    );

    if (response.statusCode == 200) {
      final List data = response.data;
      return data.map((e) => PostModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to fetch posts");
    }
  }
}
