import 'package:ai39b/repo/product_repo.dart';
import 'package:ai39b/repo/product_repo_impl.dart';
import 'package:ai39b/repo/user_repo.dart';
import 'package:ai39b/repo/user_repo_impl.dart';
import 'package:ai39b/view/authentication/login_screen.dart';
import 'package:ai39b/profile_screen.dart';
import 'package:ai39b/view/authentication/registration_screen.dart';
import 'package:ai39b/view/dashboard/dashboard_screen.dart';
import 'package:ai39b/view/splash_screen.dart';
import 'package:ai39b/viewmodel/product_view_model.dart';
import 'package:ai39b/viewmodel/user_view_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<UserRepo>(create: (_) => UserRepoImpl()),

        ChangeNotifierProvider<UserViewModel>(
          create: (context) => UserViewModel(repo: context.read<UserRepo>()),
        ),

        Provider<ProductRepo>(create: (_) => ProductRepoImpl()),

        ChangeNotifierProvider<ProductViewModel>(
          create: (context) =>
              ProductViewModel(productRepo: context.read<ProductRepo>()),
        ),


      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          // This is the theme of your application.
          //
          // TRY THIS: Try running your application with "flutter run". You'll see
          // the application has a purple toolbar. Then, without quitting the app,
          // try changing the seedColor in the colorScheme below to Colors.green
          // and then invoke "hot reload" (save your changes or press the "hot
          // reload" button in a Flutter-supported IDE, or press "r" if you used
          // the command line to start the app).
          //
          // Notice that the counter didn't reset back to zero; the application
          // state is not lost during the reload. To reset the state, use hot
          // restart instead.
          //
          // This works for code too, not just values: Most code changes can be
          // tested with just a hot reload.
          colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        ),
        home: SplashScreen(),
      ),
    );
  }
}
