import 'package:state_practice_flutter/feature/posts/domain/entity/post_entity.dart';

class PostModel extends PostEntity {
  PostModel({required super.id, required super.title});


  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(id: json['id'], title: json['title']);
  }
}
