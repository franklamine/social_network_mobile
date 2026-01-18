import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_network_mobile/Blocs/post/PostBloc.dart';
import 'package:social_network_mobile/Blocs/post/PostEvent.dart';
import 'package:social_network_mobile/Blocs/post/PostState.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:flutter/material.dart';

class PostWidget extends StatelessWidget {
  const PostWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return BlocBuilder<PostBloc, PostState>(
      builder: (context, state) {
        if (state is LoadingPostState) {
          return Center(child: CircularProgressIndicator());
        } else if (state is ErrorPostState) {
          return Center(child: Text(state.messageError));
        } else if (state is LoadedPostState) {
          final posts = state.posts;
          return ListView.builder(
            itemCount: posts.length,
            itemBuilder: (BuildContext context, int index) {
              final post = posts[index];
              timeago.setLocaleMessages('fr', timeago.FrMessages());
              String timeAgo = timeago.format(post.createAt, locale: 'fr');

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundImage: NetworkImage(
                            post.urlPhotoAuthor ?? "",
                          ),
                        ),
                        SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  post.author,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),

                                !post.isAuthor
                                    ? (post.isFollowingAuthor
                                          ? TextButton(
                                              onPressed: () {
                                                context.read<PostBloc>().add(
                                                  UnFollowUserPostEvent(
                                                    idUser: post.idAuthor,
                                                  ),
                                                );
                                              },
                                              child: Text("Suivi(e)"),
                                            )
                                          : TextButton(
                                              onPressed: () {
                                                context.read<PostBloc>().add(
                                                  FollowUserPostEvent(
                                                    idUser: post.idAuthor,
                                                  ),
                                                );
                                              },
                                              child: Text("Suivre"),
                                            ))
                                    : Container(),
                              ],
                            ),
                            Text(timeAgo, style: TextStyle()),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    child: Column(
                      children: [
                        Text(post.message, style: TextStyle(fontSize: 14)),
                      ],
                    ),
                  ),

                  SizedBox(height: 10),
                  if (post.urlPhoto != null)
                    Image.network(
                      post.urlPhoto!,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                context.read<PostBloc>().add(
                                  LikedOrDisLikedPostEvent(postId: post.id),
                                );
                              },
                              icon: Icon(
                                Icons.thumb_up,
                                color: post.isLiked ? colors.primary : null,
                              ),
                            ),
                            SizedBox(width: 5),
                            Text("${post.likeCount} Likes"),
                          ],
                        ),

                        Row(
                          children: [
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.comment),
                            ),
                            SizedBox(width: 5),
                            Text("${post.commentCount} Comments"),
                          ],
                        ),

                        Row(
                          children: [
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.share),
                            ),
                            SizedBox(width: 5),
                            Text("0 Share"),
                          ],
                        ),
                      ],
                    ),
                  ),

                  Divider(),
                ],
              );
            },
          );
        }
        return Container();
      },
    );
  }
}
