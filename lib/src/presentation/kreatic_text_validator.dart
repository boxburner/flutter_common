
class KreaticTextValidator {
  static String? min3LettersValidation(String? value) {
    if (value == null || value.isEmpty) {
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
    String patttern = r'(^(?:[+0]9)?[0-9]{10,12}$)';
    RegExp regExp = RegExp(patttern);

    if (value == null || value.isEmpty) {
      return 'Please enter mobile number';
    } else if (!regExp.hasMatch(value)) {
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
