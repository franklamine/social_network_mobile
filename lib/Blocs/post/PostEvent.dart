abstract class PostEvent {}

class AllPostEvent extends PostEvent {}

class LikedOrDisLikedPostEvent extends PostEvent {
  final int postId;

  LikedOrDisLikedPostEvent({required this.postId});
}

class FollowUserPostEvent extends PostEvent {
  final int idUser;

  FollowUserPostEvent({required this.idUser});
}

class UnFollowUserPostEvent extends PostEvent {
  final int idUser;

  UnFollowUserPostEvent({required this.idUser});
}
