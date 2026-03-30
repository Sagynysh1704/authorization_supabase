//если юзер авторизован  - попадет на хом скрин
// а если не авторизлван - попадет на логин скрин

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase_test/home_page.dart';
import 'package:supabase_test/login_page.dart';

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  Session? _session;  //хранит данные о текущей сессии
  //нужно проверить есть ли у юзера авторизация или нет 
  @override
  void initState() {
    super.initState();

    _session = Supabase.instance.client.auth.currentSession; //Заходит и проверяет авторизацию клиента, если сессия есть то возвращает объект сессии а если нет вернуть нуллл
  
  Supabase.instance.client.auth.onAuthStateChange.listen((data) {
setState(() {
  _session = data.session;
});
  });

  }


  @override
  Widget build(BuildContext context) {

if (_session == null) {
  return LoginPage();
} else {
  return HomePage();
}
  }
}