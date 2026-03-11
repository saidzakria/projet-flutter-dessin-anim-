// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
// ignore: unused_import
import 'package:flutter_animer/main.dart'; // ton fichier main.dart

void main() {
  testWidgets('Vérifie que le titre apparaît', (WidgetTester tester) async {
    // Affiche l'application
    await tester.pumpWidget(const MyApp() as Widget);

    // Vérifie que le titre est présent
    expect(find.text('Ma Bibliothèque Manga'), findsOneWidget);

    // Vérifie qu'une carte manga (ex: Naruto) est présente
    expect(find.text('Naruto'), findsOneWidget);
  });
}

class MyApp {
  const MyApp();
}
