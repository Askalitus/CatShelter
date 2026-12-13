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
