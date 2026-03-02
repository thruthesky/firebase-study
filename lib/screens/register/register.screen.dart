import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RegisterScreen extends StatefulWidget {
  // You may add routeName with dynamic parameters if needed like this:
  // static const String routeName = '/ScreenName/:id';
  // And update the push and go methods accordingly like below.
  // static Function(BuildContext ctx) go = (ctx) => ctx.go(routeName.replaceFirst(':id'));
  static const String routeName = '/Register';
  static Function(BuildContext ctx) push = (ctx) => ctx.push(routeName);
  static Function(BuildContext ctx) go = (ctx) => ctx.go(routeName);
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final email = TextEditingController();
  final password = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: Column(
        children: [
          TextField(
            controller: email,
            decoration: InputDecoration(labelText: 'Email'),
          ),
          TextField(
            controller: password,
            decoration: InputDecoration(labelText: 'Password'),
            obscureText: true,
          ),

          ElevatedButton(
            onPressed: () async {
              // If you are confident that you are not going to add your source in the try/catch, then to try/catch.
              try {
                await FirebaseAuth.instance.createUserWithEmailAndPassword(
                  email: email.text,
                  password: password.text,
                );
                if (context.mounted) {
                  context.pop();
                }
              } catch (e) {
                rethrow;
              }
            },
            child: Text("Register"),
          ),
        ],
      ),
    );
  }
}
