import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:payment/const.dart';
import 'package:provider/provider.dart';
import 'package:payment/homescreen.dart';
import 'package:payment/provider/cart_provider.dart';
import 'package:get/get.dart';
void main() async{
  await setUp();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: const MyApp(),
    ),
  );
}
Future<void>setUp()async{
  WidgetsFlutterBinding.ensureInitialized();
  Stripe.publishableKey=publishAbleKey;
    await Stripe.instance.applySettings();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomeScreen(),
    );
  }
}
