import 'package:social_network_mobile/modele/PostModele.dart';

abstract class PostState {}

class InitialPostState extends PostState {
  final List<PostModele> posts;

  InitialPostState({this.posts = const []});
}

class LoadingPostState extends PostState {}

class LoadedPostState extends PostState {
  final List<PostModele> posts;

  LoadedPostState({required this.posts});
}

class ErrorPostState extends PostState {
  final String messageError;

  ErrorPostState({required this.messageError});
}
