import 'package:state_practice_flutter/feature/posts/domain/entity/post_entity.dart';
import 'package:state_practice_flutter/feature/posts/domain/repository/post_repository.dart';

class GetPostsUseCase{

  final PostRepository repository;

  GetPostsUseCase({required this.repository});

  Future<List<PostEntity>> call() async {
    return await repository.fetchPosts();
  }


}