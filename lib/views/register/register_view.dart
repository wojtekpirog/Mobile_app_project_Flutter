import 'package:material_ui/material_ui.dart';
// Ekran rejestracji
class RegisterView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Przejdź do ekranu logowania'),
        ),
      ),
    );
  }
}