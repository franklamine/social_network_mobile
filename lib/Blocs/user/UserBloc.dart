import 'package:bloc/bloc.dart';
import 'package:social_network_mobile/Blocs/user/UserEvent.dart';
import 'package:social_network_mobile/Blocs/user/UserState.dart';
import 'package:social_network_mobile/modele/UserConnectedModel.dart';
import 'package:social_network_mobile/repository/UserRepository.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final UserRepository userRepository;

  UserBloc({required this.userRepository}) : super(InitialUserState()) {
    on<GetConnectedUserEvent>((event, emit) async {
      UserConnectedModel userConnected = await userRepository.getConnectedUser();
      emit(ConnectedUserState(userConnected: userConnected));
    });

    // on<ResetUserEvent>((event, emit) async {
    //   emit(InitialUserState());
    // });

    // add(GetConnectedUserEvent());
  }
}
