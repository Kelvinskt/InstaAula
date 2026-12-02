import 'package:flutter/material.dart';

import 'auth/acesso.dart';
import 'auth/sessao.dart';
import 'pages/home_page.dart';

class InstagramApp extends StatefulWidget {
  const InstagramApp({super.key});

  @override
  State<InstagramApp> createState() => _InstagramAppState();
}

class _InstagramAppState extends State<InstagramApp> {
  final _sessao = Sessao();

  @override
  void dispose() {
    _sessao.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'InstaAula',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff205b62)),
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
      ),
      home: ListenableBuilder(
        listenable: _sessao,
        builder: (context, child) => _sessao.conta == null
            ? LoginPage(
                sessao: _sessao,
                aplicativo: 'InstaAula',
                icone: Icons.forum_outlined,
              )
            : HomePage(sessao: _sessao),
      ),
    );
  }
}
