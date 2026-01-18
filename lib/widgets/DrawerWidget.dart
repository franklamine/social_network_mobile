import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_network_mobile/Blocs/user/UserBloc.dart';
import 'package:social_network_mobile/Blocs/user/UserState.dart';
import 'package:social_network_mobile/repository/LogoutRepository.dart';

class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [colors.surface, colors.primary],
              ),
            ),
            child: BlocBuilder<UserBloc, UserState>(
              builder: (context, state) {
                if (state is ConnectedUserState) {
                  return Column(
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context).pop();
                          Navigator.of(context).pushNamed("/profile");
                        },
                        child: CircleAvatar(
                          backgroundImage: NetworkImage(
                            state.userConnected.photoProfileUserConnected ?? "",
                          ),
                          radius: 50,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "${state.userConnected.nom} ${state.userConnected.prenom}",
                        style: TextStyle(
                          color: Colors.amber,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  );
                }
                return Container();
              },
            ),
          ),

          ListTile(
            title: Text(
              "Home",
              style: TextStyle(fontSize: 22, color: colors.primary),
            ),
            leading: Icon(Icons.home, color: colors.primary),
            trailing: Icon(Icons.arrow_right, color: colors.primary),
            onTap: () {
              Navigator.of(context).pop();
              Navigator.pushNamed(context, "/home");
            },
          ),
          Divider(height: 1, color: colors.primary),
          ListTile(
            title: Text(
              "Settings",
              style: TextStyle(fontSize: 22, color: colors.primary),
            ),
            leading: Icon(Icons.settings, color: colors.primary),
            trailing: Icon(Icons.arrow_right, color: colors.primary),
            onTap: () {
              Navigator.of(context).pop();
              Navigator.pushNamed(context, "/sittings");
            },
          ),
          Divider(height: 1, color: colors.primary),
          ListTile(
            title: Text(
              "Logout",
              style: TextStyle(fontSize: 22, color: colors.error),
            ),
            leading: Icon(Icons.logout, color: colors.error),
            onTap: () async {
              await LogoutRepository().logout();
              Navigator.pushNamedAndRemoveUntil(
                context,
                "/signin",
                (route) => false,
              );
            },
          ),
          Divider(height: 1, color: colors.primary),
        ],
      ),
    );
  }
}
