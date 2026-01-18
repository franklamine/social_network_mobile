import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Profile",
          style: TextStyle(color: colors.surface, fontSize: 33),
        ),
        elevation: 4,
        backgroundColor: colors.primary,
      ),
      body: Center(
        child: Text(
          "Page de profile utilisateur",
          style: Theme.of(context).textTheme.headlineLarge,
        ),
      ),
    );
  }
}
