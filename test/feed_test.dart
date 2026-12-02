import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:instagram_vitor/widgets/post_instagram.dart';

void main() {
  testWidgets('curtida altera contador e post pode ser salvo', (tester) async {
    await tester.binding.setSurfaceSize(const Size(420, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: PostInstagram(
            usuario: 'colega',
            local: 'Osasco',
            legenda: 'Aula de Flutter',
            cor: Colors.teal,
            icone: Icons.school,
            curtidasIniciais: 10,
          ),
        ),
      ),
    );
    await tester.tap(find.byTooltip('Curtir'));
    await tester.pumpAndSettle();
    expect(find.text('11 curtidas'), findsOneWidget);
    await tester.tap(find.byTooltip('Descurtir'));
    await tester.pumpAndSettle();
    expect(find.text('10 curtidas'), findsOneWidget);
    await tester.tap(find.byTooltip('Salvar publicação'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Remover dos salvos'), findsOneWidget);
  });
}
