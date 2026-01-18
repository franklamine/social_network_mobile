import 'package:social_network_mobile/modele/UserConnectedModel.dart';

abstract class UserState {}

class InitialUserState extends UserState {}

class ConnectedUserState extends UserState {
  final UserConnectedModel userConnected;

  ConnectedUserState({required this.userConnected});
}
