import 'package:state_practice_flutter/feature/posts/data/source/post_remote_data_source.dart';
import 'package:state_practice_flutter/feature/posts/domain/repository/post_repository.dart';

import '../../domain/entity/post_entity.dart';

class PostRepositoryImpl extends PostRepository{

  final PostRemoteDataSource dataSource;

  PostRepositoryImpl({required this.dataSource});




  @override
  Future<List<PostEntity>> fetchPosts() async {
    return await dataSource.fetchPosts();
  }

}