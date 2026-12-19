import 'package:material_ui/material_ui.dart';
import 'package:dsw62222/utils/app_images.dart';
import 'package:dsw62222/utils/app_texts.dart';
import 'package:dsw62222/utils/app_colors.dart';
import 'package:dsw62222/views/register/register_view.dart';
// Custom widgets
import 'package:dsw62222/views/widgets/basic_text_form_field.dart';
// Support for SVG
import 'package:flutter_svg/flutter_svg.dart';

// Ekran logowania
class LoginView extends StatelessWidget{
  const new({super.key});
  /*
    Ponieważ klasa dziedziczy po StatelessWidget lub StatefulWidget,
    musimy nadpisać `Widget build`
  */
  @override
  Widget build(BuildContext context) {
    // Scaffold zapewnia podstawową strukturę ekranu
    return SafeArea(
      child: Scaffold(

        body: SingleChildScrollView(
          child: SizedBox(
            width: double.infinity,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  const SizedBox(height: 62),
                  // Logo
                  SvgPicture.asset(
                    AppImages.logo,
                    width: 129,
                    height: 129
                  ),
                  const SizedBox(height: 21),
                  // Napis "Sign in"
                  _signIn,
                  const SizedBox(height: 46),
                  // Pole formularza
                  const BasicTextFormField(),
                  const SizedBox(height: 40),
                  // Pole formularza
                  const BasicTextFormField(),
                  // Przycisk "Zarejestruj się"
                  ElevatedButton(
                    child: const Text('Zarejestruj się'),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (context) => const RegisterView(),
                        ),
                      );
                    },
                  ),
                  // Napis "Zarejestruj się"
                  const Text(
                    AppTexts.signUp,
                    style: TextStyle(fontSize: 30)
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Napis `Sign in` wyrównany do lewej krawędzi
Widget get _signIn {
  return Align(
    alignment: .topLeft,
    child: const Text(
      AppTexts.signIn,
      style: TextStyle(
        fontSize: 30, 
        fontWeight: FontWeight.w700,
        color: AppColors.purpleColor
      )
    ),
  );
}
