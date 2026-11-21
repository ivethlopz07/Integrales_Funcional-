import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tareasuni/screens/login_screen.dart';

void main() {
  testWidgets('muestra errores cuando se envía el formulario vacío', (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: LoginScreen(onAuthenticate: (_, __, ___) async {}),
    ));

    await tester.tap(find.byKey(const Key('loginButton')));
    await tester.pump();

    expect(find.text('Ingresa tu correo electrónico'), findsOneWidget);
    expect(find.text('Ingresa tu contraseña'), findsOneWidget);
  });

  testWidgets('permite continuar con correo y contraseña válidos', (tester) async {
    String? loggedInEmail;
    await tester.pumpWidget(MaterialApp(
      home: LoginScreen(onAuthenticate: (email, password, createAccount) async {
        loggedInEmail = email;
      }),
    ));

    await tester.enterText(find.byKey(const Key('emailField')), 'alumno@uni.edu');
    await tester.enterText(find.byKey(const Key('passwordField')), 'clave123');
    await tester.tap(find.byKey(const Key('loginButton')));
    await tester.pumpAndSettle();

    expect(loggedInEmail, 'alumno@uni.edu');
  });

  testWidgets('muestra un mensaje cuando Firebase rechaza el acceso',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: LoginScreen(onAuthenticate: (_, __, ___) async {
        throw FirebaseAuthException(code: 'wrong-password');
      }),
    ));
    await tester.enterText(find.byKey(const Key('emailField')), 'alumno@uni.edu');
    await tester.enterText(find.byKey(const Key('passwordField')), 'clave123');
    await tester.tap(find.byKey(const Key('loginButton')));
    await tester.pumpAndSettle();

    expect(find.text('Correo o contraseña incorrectos.'), findsOneWidget);
  });

  testWidgets('envía el modo de creación de cuenta al servicio', (tester) async {
    var didRequestCreation = false;
    await tester.pumpWidget(MaterialApp(
      home: LoginScreen(
        onAuthenticate: (email, password, createAccount) async {
          didRequestCreation = createAccount;
        },
      ),
    ));
    await tester.tap(find.text('¿No tienes cuenta? Crear cuenta'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('emailField')), 'nuevo@uni.edu');
    await tester.enterText(find.byKey(const Key('passwordField')), 'clave123');
    await tester.tap(find.byKey(const Key('loginButton')));
    await tester.pumpAndSettle();

    expect(find.text('Crear cuenta'), findsOneWidget);
    expect(didRequestCreation, isTrue);
  });
}
