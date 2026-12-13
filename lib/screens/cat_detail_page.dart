import 'package:cat_shelter/models/introduction_request.dart';
import 'package:material_ui/material_ui.dart';
import 'package:cat_shelter/models/cat.dart';
import 'package:cat_shelter/utils/age_formatter.dart';

class CatDetailPage extends StatefulWidget {
  final Cat cat;

  const CatDetailPage({super.key, required this.cat});

  @override
  State<CatDetailPage> createState() => _CatDetailPage();
}

class _CatDetailPage extends State<CatDetailPage> {
  final formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController nameController = TextEditingController();

  final nameFocusNode = FocusNode();
  final emailFocusNode = FocusNode();

  String? validateName(String? value) {
    final name = value?.trim() ?? '';

    if (name.isEmpty || name.length < 2) {
      return 'Некорректное имя';
    }

    return null;
  }

  String? validateEmail(String? value) {
    final email = value?.trim() ?? '';
    final splitEmail = email.split('@');

    if (email.isEmpty ||
        splitEmail.length != 2 ||
        splitEmail[0].isEmpty ||
        splitEmail[1].isEmpty) {
      return 'Некорректный email';
    }

    return null;
  }

  void confirmIntroduction() {
    final isValid = formKey.currentState!.validate();

    if (!isValid) {
      if (validateName(nameController.text) != null) {
        nameFocusNode.requestFocus();
      } else if (validateEmail(emailController.text) != null) {
        emailFocusNode.requestFocus();
      }

      return;
    }

    FocusScope.of(context).unfocus();

    final String name = nameController.text.trim();
    final String email = emailController.text.trim();

    final IntroductionRequest result = IntroductionRequest(
      name: name,
      email: email,
    );

    Navigator.of(context).pop<IntroductionRequest>(result);
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    nameFocusNode.dispose();
    emailFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final cat = widget.cat;

    return Scaffold(
      appBar: AppBar(title: Text(cat.name), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: 16,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 20,
                    children: [
                      Row(
                        spacing: 8,
                        children: [
                          Icon(Icons.pets, color: colorScheme.primary),
                          Expanded(
                            child: Text(
                              cat.name,
                              style: textTheme.headlineMedium,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        'Возраст: ${formatCatAge(cat.age)}',
                        style: textTheme.bodyMedium,
                      ),
                      Text(cat.description, style: textTheme.bodyMedium),
                      TextFormField(
                        controller: nameController,
                        focusNode: nameFocusNode,
                        textInputAction: TextInputAction.next,
                        textCapitalization: TextCapitalization.words,
                        decoration: InputDecoration(
                          labelText: 'Ваше имя',
                          hintText: 'Как к вам обращаться?',
                          border: const OutlineInputBorder(),
                        ),
                        validator: (value) {
                          return validateName(value);
                        },
                        onFieldSubmitted: (_) {
                          emailFocusNode.requestFocus();
                        },
                      ),
                      TextFormField(
                        controller: emailController,
                        focusNode: emailFocusNode,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.done,
                        decoration: InputDecoration(
                          labelText: 'Электронная почта',
                          hintText: 'example@mail.com',
                          border: const OutlineInputBorder(),
                        ),
                        validator: (value) {
                          return validateEmail(value);
                        },
                        onFieldSubmitted: (_) {
                          confirmIntroduction();
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: confirmIntroduction,
              child: Text('Хочу познакомиться'),
            ),
          ],
        ),
      ),
    );
  }
}
