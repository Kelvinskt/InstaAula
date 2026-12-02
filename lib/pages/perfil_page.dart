import 'package:flutter/material.dart';

import '../auth/perfil.dart';
import '../auth/sessao.dart';

class PerfilPage extends StatelessWidget {
  const PerfilPage({required this.sessao, super.key});

  final Sessao sessao;

  @override
  Widget build(BuildContext context) => PerfilConta(sessao: sessao);
}
