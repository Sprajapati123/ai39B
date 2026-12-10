import 'package:ai39b/view/authentication/login_screen.dart';
import 'package:ai39b/view/dashboard/dashboard_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    navigate();
  }

  navigate() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? userId = prefs.getString('userId');

    await Future.delayed(Duration(seconds: 3), () {
      if(userId == null){
        Navigator.pushReplacement(
            context, MaterialPageRoute(
          builder: (context) => LoginScreen(),));
      }else{
        Navigator.pushReplacement(
            context, MaterialPageRoute(
          builder: (context) => DashboardScreen(),));
      }

    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Image.asset("assets/images/fb.png", height: 70, width: 70,),

          SizedBox(height: 100,),

          SpinKitPouringHourGlassRefined(
            color: Colors.blue,
            size: 60.0,
          ),

        ],


      ),
    );
  }
}
