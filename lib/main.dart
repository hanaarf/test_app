import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/blocs/Product/list/product_list_bloc.dart';
import 'package:test_app/pages/splash_screen.dart';
import 'package:test_app/repositori/ProductRepositori.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
     return MultiBlocProvider(
      providers: [
        BlocProvider<ProductListBloc>(
          create: (_) => ProductListBloc(repository: Productrepositori()),
        ),
      ],
      child: MaterialApp(
        title: 'Bakery App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
        ),
        home: const SplashScreen(),
      ),
    );
  }
}
