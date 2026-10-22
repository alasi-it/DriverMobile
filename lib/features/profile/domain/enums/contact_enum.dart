import 'package:flutter/material.dart';

enum ContactType { mobile, phone, fax, whatsapp, email, other }

extension ContactTypeExt on ContactType {
  String get id {
    switch (this) {
      case ContactType.mobile:
        return '0';
      case ContactType.phone:
        return '1';
      case ContactType.fax:
        return '2';
      case ContactType.whatsapp:
        return '3';
      case ContactType.email:
        return '4';
      case ContactType.other:
        return '5';
    }
  }

  String get labelKey {
    switch (this) {
      case ContactType.mobile:
        return 'contacts.type.mobile';
      case ContactType.phone:
        return 'contacts.type.phone';
      case ContactType.fax:
        return 'contacts.type.fax';
      case ContactType.whatsapp:
        return 'contacts.type.whatsapp';
      case ContactType.email:
        return 'contacts.type.email';
      case ContactType.other:
        return 'contacts.type.other';
    }
  }

  bool get isPhoneField => this == ContactType.mobile;

  TextInputType get keyboardType {
    if (this == ContactType.email) return TextInputType.emailAddress;
    return TextInputType.phone;
  }
}
