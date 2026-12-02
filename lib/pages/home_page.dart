import 'package:flutter/material.dart';

import '../auth/sessao.dart';
import 'buscar_page.dart';
import 'feed_page.dart';
import 'perfil_page.dart';
import 'reels_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({required this.sessao, super.key});

  final Sessao sessao;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int indiceAtual = 0;

  @override
  Widget build(BuildContext context) {
    final telas = [
      const FeedPage(),
      const BuscarPage(),
      const ReelsPage(),
      PerfilPage(sessao: widget.sessao),
    ];

    return Scaffold(
      body: IndexedStack(index: indiceAtual, children: telas),
      bottomNavigationBar: NavigationBar(
        height: 68,
        backgroundColor: Colors.white,
        indicatorColor: Theme.of(context).colorScheme.primaryContainer,
        onDestinationSelected: (novoIndice) {
          setState(() {
            indiceAtual = novoIndice;
          });
        },
        selectedIndex: indiceAtual,

        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Início',
          ),
          NavigationDestination(
            icon: Icon(Icons.search),
            selectedIcon: Icon(Icons.search, size: 30),
            label: 'Buscar',
          ),
          NavigationDestination(
            icon: Icon(Icons.movie_outlined),
            selectedIcon: Icon(Icons.movie),
            label: 'Reels',
          ),
          NavigationDestination(
            icon: Icon(Icons.person),
            selectedIcon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}
