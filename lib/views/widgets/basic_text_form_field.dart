import 'package:material_ui/material_ui.dart';

class BasicTextFormField extends StatelessWidget {
  // Pola klasy
  final String initialValue;
  // Konstruktor
  const new({
    super.key,
    this.initialValue = ''
  });

  @override
  Widget build(BuildContext context) {
    return BasicTextFormField(initialValue: initialValue);
  }
}
