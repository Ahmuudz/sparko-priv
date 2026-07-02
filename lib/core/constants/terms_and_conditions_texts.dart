import 'package:flutter/material.dart';
import 'package:sparko/generated/l10n.dart';

class TermsAndConditionsTexts {
  TermsAndConditionsTexts._();

  static String getHeaderTitle(BuildContext context) => S.of(context).termsHeaderTitle;
  
  static List<Map<String, String>> getPolicyItems(BuildContext context) {
    final s = S.of(context);
    return [
      {
        'title': s.policyScopeTitle,
        'description': s.policyScopeDesc,
      },
      {
        'title': s.policyIdentityTitle,
        'description': s.policyIdentityDesc,
      },
      {
        'title': s.policyPrivacyTitle,
        'description': s.policyPrivacyDesc,
      },
      {
        'title': s.policyProfessionalTitle,
        'description': s.policyProfessionalDesc,
      },
      {
        'title': s.policySubscriptionsTitle,
        'description': s.policySubscriptionsDesc,
      },
      {
        'title': s.policyLiabilityTitle,
        'description': s.policyLiabilityDesc,
      },
      {
        'title': s.policySuspensionTitle,
        'description': s.policySuspensionDesc,
      },
      {
        'title': s.policyUpdatesTitle,
        'description': s.policyUpdatesDesc,
      },
    ];
  }
}
