import 'package:msvn/main.dart';

import '../enums/authentication_type.dart';

AuthenticationType getAuthenticationType(num i) {
  switch (i) {
    case 0:
      return AuthenticationType.STATIC_PIN;
      break;
    case 1:
      return AuthenticationType.TOKEN;
      break;
    // case 2:
    //   break;
    case 3:
      return AuthenticationType.DYNAMIC_PIN;
      break;
    case 4:
      return AuthenticationType.OTP;
      break;

    default:
      return AuthenticationType.DEFAULT;
  }
}

String getStringAuthenticationType(AuthenticationType i) {
  switch (i) {
    case AuthenticationType.STATIC_PIN:
      return LocaleKeys.authern_title_note_PIN.tr();
      break;
    case AuthenticationType.TOKEN:
      return LocaleKeys.authern_title_note_Token.tr();
      break;
    // case 2:
    //   break;
    case AuthenticationType.DYNAMIC_PIN:
      return LocaleKeys.authern_title_note_dynamic_PIN.tr();
      break;
    case AuthenticationType.OTP:
      return LocaleKeys.authern_title_note_OTP.tr();
      break;
    case AuthenticationType.DEFAULT:
      return "...";
    default:
      return "...";
  }
}
