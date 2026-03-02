import 'package:fb/screens/login/login.screen.dart';
import 'package:fb/screens/profile/profile.screen.dart';
import 'package:fb/screens/register/register.screen.dart';
import 'package:fb/widgets/user/my_data.dart';
import 'package:fb/widgets/user/user_ready.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatefulWidget {
  // You may add routeName with dynamic parameters if needed like this:
  // static const String routeName = '/ScreenName/:id';
  // And update the push and go methods accordingly like below.
  // static Function(BuildContext ctx) go = (ctx) => ctx.go(routeName.replaceFirst(':id'));
  static const String routeName = '/';
  static Function(BuildContext ctx) push = (ctx) => ctx.push(routeName);
  static Function(BuildContext ctx) go = (ctx) => ctx.go(routeName);
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter & Firebase')),
      body: Column(
        children: [
          MyData(builder: (c, data) => Text('Your name: ${data['name']}')),
          UserReady(
            yes: () => Column(
              children: [
                ElevatedButton(
                  onPressed: () {
                    ProfileScreen.push(context);
                  },
                  child: Text('Profile'),
                ),
                ElevatedButton(onPressed: () {}, child: Text('Logout')),
              ],
            ),
            no: () => Column(
              children: [
                ElevatedButton(
                  onPressed: () {
                    LoginScreen.push(context);
                  },
                  child: Text('Login'),
                ),
                ElevatedButton(
                  onPressed: () {
                    RegisterScreen.push(context);
                  },
                  child: Text('Register'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
