import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'pages/home_page.dart';
import 'pages/detail_page.dart';
import 'pages/modal_page.dart';


void main() {
  runApp(const MyApp());
}


final _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: '/detail/:id',
      builder: (context, state) {
        final id = state.pathParameters['id'] ?? '1';
        return DetailPage(bodegaId: id, item: '2',);
      },
    ),
    GoRoute(
      path: '/modal',
      builder: (context, state) => const ModalPage(message: '3',),
    ),
  ],
);


class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Taller: go_router & ciclo de vida',
      routerConfig: _router,
      theme: ThemeData(primarySwatch: Colors.indigo),
    );
  }
}