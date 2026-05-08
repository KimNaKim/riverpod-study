import 'package:flutter/material.dart';
import 'package:flutter_blog/ui/pages/auth/login_page/login_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {

  //맨 처음 그림이 그려지기 직전전 반드시 실행되는 메서드 - 상태 초기화
  @override
  void initState() {
    super.initState();

    Future.delayed(Duration(seconds: 5), () {
       Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginPage()));
    },);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset("assets/splash.gif", 
          width: double.infinity, 
          fit: BoxFit.cover
        ),
      ),
    );
  }
}