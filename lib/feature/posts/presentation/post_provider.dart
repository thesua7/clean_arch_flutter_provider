import 'package:flutter/cupertino.dart';
import 'package:state_practice_flutter/feature/posts/domain/entity/post_entity.dart';
import 'package:state_practice_flutter/feature/posts/domain/usecase/get_posts_use_case.dart';

class PostProvider extends ChangeNotifier {
  final GetPostsUseCase getPostsUseCase;

  PostProvider({required this.getPostsUseCase});

  List<PostEntity> _posts = [];

  List<PostEntity> get posts => _posts;

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  String _errorMessage = "";

  String get errorMessage => _errorMessage;

  Future<void> fetchPosts() async {
    _isLoading = true;
    _errorMessage = "";
    notifyListeners();

    try {
      _posts = await getPostsUseCase();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
