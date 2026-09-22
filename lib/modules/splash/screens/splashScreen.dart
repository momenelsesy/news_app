import 'package:flutter/material.dart';

import '../../layout/persentation/view/screens/layout_screen.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) {
        return  LayoutScreen();
      }));
    });
    super.initState();
  }

  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          Expanded(child: Image(image: AssetImage('assets/logo/mic.png'))),
          Image(
            image: AssetImage('assets/logo/routeLogo.png'),
            width: 214,
            height: 85,
          ),
        ],
      ),
    );
  }
}
