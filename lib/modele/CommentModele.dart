
class CommentModele {
  int id;
  int publicationId;
  String message;
  String auteurComment;
  String? photoAuteurComment;
  DateTime date;

  CommentModele({
    required this.id,
    required this.publicationId,
    required this.message,
    required this.auteurComment,
    this.photoAuteurComment,
    required this.date,
  });

  factory CommentModele.fromJson(Map<String, dynamic> json) {
    return CommentModele(
      id: json["id"],
      publicationId: json["PublicationId"],
      message: json["message"],
      auteurComment: json["auteurComment"],
      photoAuteurComment: json["photoAuteurComment"],
      date: DateTime.parse(json["date"]),
    );
  }

}