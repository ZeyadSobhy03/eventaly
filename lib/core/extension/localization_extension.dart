import 'package:flutter_gen/gen_l10n/app_localizations.dart';

extension CategoryTranslation on AppLocalizations {
  String getTranslatedCategory(String key) {
    switch (key) {
      case 'category_all':
        return category_all;
      case 'category_sports':
        return category_sports;
      case 'category_birthday':
        return category_birthday;
      case 'category_meeting':
        return category_meeting;
      case 'category_gaming':
        return category_gaming;
      case 'category_eating':
        return category_eating;
      case 'category_holiday':
        return category_holiday;
      case 'category_exhibition':
        return category_exhibition;
      case 'category_workshop':
        return category_workshop;
      case 'category_bookclub':
        return category_bookclub;
      default:
        return key;
    }
  }
}
