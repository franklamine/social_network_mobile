class PostModele {
  int id;
  int idAuthor;
  String message;
  String? urlPhoto;
  String? urlVideo;
  String author;
  String? urlPhotoAuthor;
  int commentCount;
  int likeCount;
  bool isAuthor;
  bool isLiked;
  bool isFollowingAuthor;
  DateTime createAt;

  PostModele({
    required this.id,
    required this.idAuthor,
    required this.message,
    this.urlPhoto,
    this.urlVideo,
    required this.author,
    this.urlPhotoAuthor,
    required this.commentCount,
    required this.likeCount,
    required this.isAuthor,
    required this.isLiked,
    required this.isFollowingAuthor,
    required this.createAt,
  });

  factory PostModele.fromJson(Map<String, dynamic> json) {
    return PostModele(
      id: json["id"],
      idAuthor: json["idAuthor"],
      message: json["message"],
      urlPhoto: json["urlPhoto"],
      urlVideo: json["urlVideo"],
      author: json["author"],
      urlPhotoAuthor: json["urlPhotoAuthor"],
      commentCount: json["commentCount"],
      likeCount: json["likeCount"],
      isAuthor: json["isAuthor"],
      isLiked: json["isLiked"],
      isFollowingAuthor: json["isFollowingAuthor"],
      createAt: DateTime.parse(json["createAt"]),
    );
  }

  PostModele copyWith({
    bool? isLiked,
    int? likeCount,
    bool? isFollowingAuthor,
  }) {
    return PostModele(
      id: id,
      idAuthor: idAuthor,
      message: message,
      urlPhoto: urlPhoto,
      urlVideo: urlVideo,
      author: author,
      urlPhotoAuthor: urlPhotoAuthor,
      commentCount: commentCount,
      likeCount: likeCount ?? this.likeCount,
      isAuthor: isAuthor,
      isLiked: isLiked ?? this.isLiked,
      isFollowingAuthor: isFollowingAuthor ?? this.isFollowingAuthor,
      createAt: createAt,
    );
  }
}
