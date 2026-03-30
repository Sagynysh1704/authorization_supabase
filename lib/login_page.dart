import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

Future _signUpEmail() async {
  setState(() {
    _isLoading = true;
  });

  try{
    await Supabase.instance.client.auth.signUp(
    email: _emailController.text, 
    password: _passwordController.text, 
    );

ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Регистрация прошла успешна!'))

     );

  }catch (e) {

ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Произошла ошибка')));


    print(e);
  } finally {
    print('FINALLY');
  }

    setState(() {
      _isLoading = false;
    });
}


Future _signInmail() async {
  setState(() {
    _isLoading = true;
  });

  try{
     await Supabase.instance.client.auth.signInWithPassword(
      email: _emailController.text,
      password: _passwordController.text, 
     );

     ScaffoldMessenger.of(
      context).showSnackBar(
      SnackBar(content: Text('Успешно вошли в аккаунт'))

     );

print(Supabase.instance.client.auth.currentUser?.email);

  }catch (e) {
    print(e);
     ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Произошла ошибка')));

    
  } finally {
    print('FINALLY');
  }

    setState(() {
      _isLoading = false;
    });
}

Future _signInAnon() async {
  setState (() {
    _isLoading = true;
  });

  try{
    await Supabase.instance.client.auth.signInAnonymously();
    ScaffoldMessenger.of(
      context, 
      ).showSnackBar(SnackBar(content: Text('Успешно вошли в аккаунт')));
  } catch (e) {
 ScaffoldMessenger.of(
  context,
  ).showSnackBar(
      SnackBar(content: Text('Произошла ошибка')));
  }
  setState(() {
    _isLoading = false;
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
body: SafeArea(
  child: Padding(
    padding: const EdgeInsets.symmetric(
      horizontal: 24,
      vertical: 24
    ),
    child: SingleChildScrollView(
      child: Column(
        children: [
          Text('Авторизация'),
          SizedBox(height: 20,),
          //email loging
          Text('Почта:'),
          SizedBox(height: 5,),
          TextFormField(
            controller: _emailController,
          ),
          SizedBox(height: 15,),
          Text('Пароль:'),
          SizedBox(height: 15,),
          TextFormField(
          controller: _passwordController,
            obscureText: true,
            decoration: InputDecoration(

            ),
          ),
          SizedBox(height: 20,),
          ElevatedButton(onPressed: () {
            _signInmail();
          }, child: Text('Войти')),
          SizedBox(height: 20,),
          ElevatedButton(onPressed: () {
            _signUpEmail();
          }, child: Text('Зарегистроваться')),
          SizedBox(height: 20,),
    OutlinedButton(onPressed: () {
      _signInAnon();
    }, child: Text('Войти анонимно')),
    SizedBox(height: 20,),
    if(_isLoading)
    CircularProgressIndicator.adaptive()
        ],
      ),
    ),
  ),
),


    );
  }
}