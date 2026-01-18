import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_network_mobile/Blocs/post/PostBloc.dart';
import 'package:social_network_mobile/Blocs/user/UserBloc.dart';
import 'package:social_network_mobile/pages/HomePage.dart';
import 'package:social_network_mobile/pages/ProfilePage.dart';
import 'package:social_network_mobile/pages/SignInPage.dart';
import 'package:social_network_mobile/pages/SignUpPage.dart';
import 'package:social_network_mobile/repository/FollowUnFollowRepository.dart';
import 'package:social_network_mobile/repository/LikePostRepository.dart';
import 'package:social_network_mobile/repository/PostRepository.dart';
import 'package:social_network_mobile/pages/SplashPage.dart';
import 'package:social_network_mobile/repository/UserRepository.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => PostBloc(
            postRepository: PostRepository(),
            likePostRepository: LikePostRepository(),
            followUnFollowRepository: FollowUnFollowRepository(),
          ),
        ),
        BlocProvider(
          create: (context) => UserBloc(userRepository: UserRepository()),
        ),
      ],
      child: MaterialApp(
        title: "Social-Network",
        home: const SplashPage(),
        // initialRoute: "/home",
        routes: {
          "/signup": (context) => SignUpPage(),
          "/signin": (context) => SignInPage(),
          "/home": (context) => HomePage(),
          "/profile": (context) => ProfilePage(),
        },
        theme: ThemeData(
          // useMaterial3: false,
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.teal,
            brightness: Brightness.light,
          ),
          appBarTheme: AppBarTheme(
            iconTheme: IconThemeData(color: Colors.white),
            backgroundColor: Colors.teal,
            // actionsIconTheme: IconThemeData(color: Colors.white),
          ),
          iconTheme: IconThemeData(color: Colors.grey),
          // scaffoldBackgroundColor: Colors.grey[100],
        ),
      ),
    );
  }
}
