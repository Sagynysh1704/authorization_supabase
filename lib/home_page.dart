import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final user = Supabase.instance.client.auth.currentUser;


Future _signOut() async{
  await Supabase.instance.client.auth.signOut();
}

  @override
  Widget build(BuildContext context) {
    final String displayName = user?.email ?? 'Пользователь';
    return Scaffold(
      appBar: AppBar(
        title: Text('Главная страница'),
        actions: [ //кнопки которые отабражаются на правой верхней стороне приложения
          IconButton(onPressed: () {
            _signOut();
          }, 
          icon: Icon(Icons.logout),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: SafeArea(child: Column(children: [Text('Привет, ${displayName}')])),
      ),
    );
  }
}