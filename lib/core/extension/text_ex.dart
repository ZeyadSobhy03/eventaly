extension StringEx on String{
  String get viewInputAfterTrimmed {
    List<String> chars = split("");
    chars.removeWhere((char) =>
    char
        .trim()
        .isEmpty);
    String validInput = chars.join("");
    return validInput;
  }

  bool get isValidEmail {
    // Simple and widely accepted email regex
    final RegExp emailRegex = RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
    );
    return emailRegex.hasMatch(this);
  }


}