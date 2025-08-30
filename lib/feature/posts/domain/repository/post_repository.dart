

import 'package:state_practice_flutter/feature/posts/domain/entity/post_entity.dart';

abstract class PostRepository{
  Future<List<PostEntity>> fetchPosts();

}