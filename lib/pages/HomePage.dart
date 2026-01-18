import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:social_network_mobile/Blocs/user/UserBloc.dart';
import 'package:social_network_mobile/Blocs/user/UserState.dart';
import 'package:social_network_mobile/widgets/DrawerWidget.dart';
import 'package:social_network_mobile/widgets/PostWidget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      drawer: DrawerWidget(),
      appBar: AppBar(
        title: Text(
          "ClickLove",
          style: GoogleFonts.poppins(
            fontSize: 35,
            fontWeight: FontWeight.bold,
            color: Colors.amber,
          ),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.add), iconSize: 30),
          IconButton(onPressed: () {}, icon: Icon(Icons.search), iconSize: 30),
          IconButton(onPressed: () {}, icon: Icon(Icons.message), iconSize: 30),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(50),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: () {
                  Navigator.of(context).pushNamed("/profile");
                },
                icon: BlocBuilder<UserBloc, UserState>(
                  builder: (context, state) {
                    if (state is ConnectedUserState) {
                      return CircleAvatar(
                        backgroundImage: NetworkImage(
                          state.userConnected.photoProfileUserConnected ?? "",
                        ),
                      );
                    }
                    return CircleAvatar();
                  },
                ),
              ),
              Expanded(
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: "What's your mind?",
                    filled: true,
                    fillColor: Colors.white,
                    isDense: true,
                    contentPadding: EdgeInsets.all(5),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(40),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.search),
                iconSize: 30,
                color: Colors.white,
              ),
            ],
          ),
        ),
      ),
      body: PostWidget(),
    );
  }
}
