class UserConnectedModel {
  int id;
  String nom;
  String prenom;
  String? photoProfileUserConnected;
  String? photoCouvertureUserConnected;

  UserConnectedModel({
    required this.id,
    required this.nom,
    required this.prenom,
    this.photoProfileUserConnected,
    this.photoCouvertureUserConnected,
  });

  factory UserConnectedModel.fromJson(Map<String, dynamic> json) {
    return UserConnectedModel(
      id: json["id"],
      nom: json["nom"],
      prenom: json["prenom"],
      photoProfileUserConnected: json["photoProfileUserConnected"],
      photoCouvertureUserConnected: json["photoCouvertureUserConnected"],
    );
  }
}
