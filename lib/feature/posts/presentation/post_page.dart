import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_practice_flutter/feature/posts/presentation/post_provider.dart';

class PostsPage extends StatelessWidget {
  const PostsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Posts (Clean Arch + Dio)")),
      body: Center(
        child: Consumer<PostProvider>(
          builder: (context, provider, child) {
            if (provider.isLoading) {
              return const CircularProgressIndicator();
            } else if (provider.errorMessage.isNotEmpty) {
              return Text("Error: ${provider.errorMessage}");
            } else {
              return ListView.builder(
                itemCount: provider.posts.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(provider.posts[index].id.toString()),
                    subtitle: Text(provider.posts[index].title),
                  );
                },
              );
            }
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<PostProvider>().fetchPosts();
        },

        child: const Icon(Icons.refresh),
      ),
    );
  }
}

// WITH context.watch and context.read

// class PostsPage extends StatelessWidget {
//   const PostsPage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final provider = context.watch<PostProvider>();
//
//     return Scaffold(
//       appBar: AppBar(title: const Text("Posts (Clean Arch + Dio)")),
//       body: Center(
//         child: provider.isLoading
//             ? const CircularProgressIndicator()
//             : provider.errorMessage.isNotEmpty
//             ? Text("Error: ${provider.errorMessage}")
//             : ListView.builder(
//           itemCount: provider.posts.length,
//           itemBuilder: (context, index) {
//             final post = provider.posts[index];
//             return ListTile(
//               title: Text(post.title),
//               subtitle: Text("ID: ${post.id}"),
//             );
//           },
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           context.read<PostProvider>().fetchPosts();
//         },
//
//         child: const Icon(Icons.refresh),
//       ),
//     );
//   }
// }
