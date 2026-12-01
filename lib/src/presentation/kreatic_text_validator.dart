
class KreaticTextValidator {
  /// Champ obligatoire : refuse une valeur vide ou composée uniquement
  /// d'espaces, sans contrainte de longueur (adapté aux noms et prénoms
  /// courts : « Li », « Jo »…).
  static String? requiredValidation(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Veuillez remplir ce champ';
    }
    return null;
  }

  static String? min3LettersValidation(String? value) {
    if (value == null || value.trim().length < 3) {
      return 'Veuillez remplir ce champ avec au minimum 3 caractères';
    }
    return null;
  }

  static String? digitValidator(String? value, int minLenght) {
    if (value == null ||
        value.isEmpty ||
        value.length < minLenght ||
        !isNumeric(value)) {
      return 'Veuillez remplir ce champ avec $minLenght chiffres';
    }
    return null;
  }

  static String? numberValidator(String? value) {
    if (value == null || value.isEmpty || !isNumeric(value)) {
      return 'Veuillez remplir ce champ avec des chiffres';
    }
    return null;
  }

  static String? validatePhone(String? value) {
    // Format international (+41 79…, 0041 79…) ou national à 10 chiffres
    // (079…). Espaces, points, tirets et parenthèses sont ignorés.
    final regExp = RegExp(r'^(?:(?:\+|00)[1-9]\d{6,14}|0\d{9})$');

    if (value == null || value.isEmpty) {
      return 'Please enter mobile number';
    } else if (!regExp.hasMatch(value.replaceAll(RegExp(r'[\s.\-()]'), ''))) {
      return 'Please enter valid mobile number';
    }
    return null;
  }

  static bool isNumeric(String s) {
    var parsedValue = double.tryParse(s);
    return parsedValue != null;
  }

  static String? validateEmail(String? value) {
    String pattern =
        r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]"
        r"{0,253}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]"
        r"{0,253}[a-zA-Z0-9])?)*$";
    RegExp regex = RegExp(pattern);
    if (value == null || value.isEmpty || !regex.hasMatch(value)) {
      return 'Enter a valid email address';
    } else {
      return null;
    }
  }
}
