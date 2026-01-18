import 'package:bloc/bloc.dart';
import 'package:social_network_mobile/Blocs/post/PostEvent.dart';
import 'package:social_network_mobile/Blocs/post/PostState.dart';
import 'package:social_network_mobile/modele/PostModele.dart';
import 'package:social_network_mobile/repository/LikePostRepository.dart';
import 'package:social_network_mobile/repository/PostRepository.dart';
import 'package:social_network_mobile/repository/FollowUnFollowRepository.dart';

class PostBloc extends Bloc<PostEvent, PostState> {
  final PostRepository postRepository;
  final LikePostRepository likePostRepository;
  final FollowUnFollowRepository followUnFollowRepository;

  PostBloc({
    required this.postRepository,
    required this.likePostRepository,
    required this.followUnFollowRepository,
  }) : super(InitialPostState()) {
    //evenement pour charger toutes les publications
    on<AllPostEvent>((event, emit) async {
      try {
        emit(LoadingPostState());
        List<PostModele> posts = await postRepository.getAllPost();
        emit(LoadedPostState(posts: posts));
      } on Exception catch (e) {
        emit(ErrorPostState(messageError: e.toString()));
      }
    });

    //evenement pour liker ou disliker une publication
    on<LikedOrDisLikedPostEvent>((event, emit) async {
      try {
        if (state is! LoadedPostState) return;
        int countLike = await likePostRepository.likedOrDislikedPost(
          event.postId,
        );
        LoadedPostState currentPostState = state as LoadedPostState;

        List<PostModele> updatePosts = currentPostState.posts.map((post) {
          if (post.id == event.postId) {
            return post.copyWith(isLiked: !post.isLiked, likeCount: countLike);
          }
          return post;
        }).toList();

        emit(LoadedPostState(posts: updatePosts));
      } on Exception catch (e) {
        emit(ErrorPostState(messageError: e.toString()));
      }
    });

    //evenement pour follow un utilisateurs
    on<FollowUserPostEvent>((event, emit) async {
      try {
        if (state is! LoadedPostState) return;
        await followUnFollowRepository.followUser(event.idUser);
        LoadedPostState currentPostState = state as LoadedPostState;

        List<PostModele> updatePosts = currentPostState.posts.map((post) {
          if (post.idAuthor == event.idUser) {
            return post.copyWith(isFollowingAuthor: !post.isFollowingAuthor);
          }
          return post;
        }).toList();

        emit(LoadedPostState(posts: updatePosts));
      } on Exception catch (e) {
        emit(ErrorPostState(messageError: e.toString()));
      }
    });

    //evenement pour unfollow un utilisateurs
    on<UnFollowUserPostEvent>((event, emit) async {
      try {
        if (state is! LoadedPostState) return;
        await followUnFollowRepository.unFollowUser(event.idUser);
        LoadedPostState currentPostState = state as LoadedPostState;

        List<PostModele> updatePosts = currentPostState.posts.map((post) {
          if (post.idAuthor == event.idUser) {
            return post.copyWith(isFollowingAuthor: !post.isFollowingAuthor);
          }
          return post;
        }).toList();

        emit(LoadedPostState(posts: updatePosts));
      } on Exception catch (e) {
        emit(ErrorPostState(messageError: e.toString()));
      }
    });

    // add(AllPostEvent());
  }
}
