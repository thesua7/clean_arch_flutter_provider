import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_practice_flutter/feature/posts/data/repository/post_repository_impl.dart';
import 'package:state_practice_flutter/feature/posts/data/source/post_remote_data_source.dart';
import 'package:state_practice_flutter/feature/posts/domain/usecase/get_posts_use_case.dart';
import 'package:state_practice_flutter/feature/posts/presentation/post_page.dart';

import 'feature/posts/presentation/post_binding.dart';
import 'feature/posts/presentation/post_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ...PostBinding.providers(),

      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Flutter Demo', home: PostsPage());
  }
}

// 1 way of implementation of Provider without  binding
// final dio = Dio();
// final remoteDataSource = PostRemoteDataSource(dio: dio);
// final postRepository = PostRepositoryImpl(dataSource: remoteDataSource);
// final getPostUseCase = GetPostsUseCase(repository: postRepository);
// final postProvider = PostProvider(getPostsUseCase: getPostUseCase);
//
// runApp(
// ChangeNotifierProvider(create: (_) => postProvider..fetchPosts(), child: const MyApp()),
// );


// for multiple modules
// providers: [
// ...PostsBinding.providers(),
// ...AuthBinding.providers(),
// ],