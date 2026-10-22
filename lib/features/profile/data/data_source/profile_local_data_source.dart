import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:isnad_worker/features/profile/data/model/faq_model.dart';
import 'package:isnad_worker/features/profile/data/model/policy_section_model.dart';

/// Reads the FAQ and policies content from bundled JSON files.
/// The JSON shape mirrors the expected API response, so this can be
/// swapped for a remote call later without touching the UI.
class ProfileLocalDataSource {
  static const _faqPath = 'assets/data/faq.json';
  static const _policiesPath = 'assets/data/policies.json';

  Future<List<FaqModel>> getFaqs() async {
    final data = await _loadData(_faqPath) as List;
    return data.map((e) => FaqModel.fromMap(e)).toList();
  }

  Future<PrivacyPolicyModel> getPolicies() async {
    final data = await _loadData(_policiesPath);
    return PrivacyPolicyModel.fromMap(data);
  }

  Future<dynamic> _loadData(String path) async {
    final json = jsonDecode(await rootBundle.loadString(path));
    return json['data'];
  }
}
