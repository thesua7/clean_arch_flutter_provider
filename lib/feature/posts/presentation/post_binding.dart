import 'package:dio/dio.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:state_practice_flutter/feature/posts/presentation/post_provider.dart';

import '../data/repository/post_repository_impl.dart';
import '../data/source/post_remote_data_source.dart';
import '../domain/usecase/get_posts_use_case.dart';

class PostBinding {
  static List<SingleChildWidget> providers() {
    final dio = Dio();
    final remoteDataSource = PostRemoteDataSource(dio: dio);
    final postRepository = PostRepositoryImpl(dataSource: remoteDataSource);
    final getPostUseCase = GetPostsUseCase(repository: postRepository);

    return [
      ChangeNotifierProvider(
        create: (_) =>
            PostProvider(getPostsUseCase: getPostUseCase)..fetchPosts(),
      ),
    ];
  }
}
