// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(_current != null,
        'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(instance != null,
        'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `مرحباً`
  String get hello {
    return Intl.message(
      'مرحباً',
      name: 'hello',
      desc: '',
      args: [],
    );
  }

  /// `تسجيل الخروج`
  String get logout {
    return Intl.message(
      'تسجيل الخروج',
      name: 'logout',
      desc: '',
      args: [],
    );
  }

  /// `هل أنت متأكد من تسجيل الخروج؟`
  String get confirmLogout {
    return Intl.message(
      'هل أنت متأكد من تسجيل الخروج؟',
      name: 'confirmLogout',
      desc: '',
      args: [],
    );
  }

  /// `نعم، سجل خروج`
  String get yes {
    return Intl.message(
      'نعم، سجل خروج',
      name: 'yes',
      desc: '',
      args: [],
    );
  }

  /// `لا، شكرا`
  String get no {
    return Intl.message(
      'لا، شكرا',
      name: 'no',
      desc: '',
      args: [],
    );
  }

  /// `الإشعارات`
  String get notifications {
    return Intl.message(
      'الإشعارات',
      name: 'notifications',
      desc: '',
      args: [],
    );
  }

  /// `اللغة`
  String get language {
    return Intl.message(
      'اللغة',
      name: 'language',
      desc: '',
      args: [],
    );
  }

  /// `الخصوصية والأمان`
  String get privacyAndSecurity {
    return Intl.message(
      'الخصوصية والأمان',
      name: 'privacyAndSecurity',
      desc: '',
      args: [],
    );
  }

  /// `الدعم`
  String get support {
    return Intl.message(
      'الدعم',
      name: 'support',
      desc: '',
      args: [],
    );
  }

  /// `محادثة الدعم`
  String get technicalSupport {
    return Intl.message(
      'محادثة الدعم',
      name: 'technicalSupport',
      desc: '',
      args: [],
    );
  }

  /// `رجوع`
  String get back {
    return Intl.message(
      'رجوع',
      name: 'back',
      desc: '',
      args: [],
    );
  }

  /// `اكتب رسالة...`
  String get writeMessage {
    return Intl.message(
      'اكتب رسالة...',
      name: 'writeMessage',
      desc: '',
      args: [],
    );
  }

  /// `تم تسجيل الخروج بنجاح.`
  String get logoutSuccess {
    return Intl.message(
      'تم تسجيل الخروج بنجاح.',
      name: 'logoutSuccess',
      desc: '',
      args: [],
    );
  }

  /// `الرسالة الأولى ،\nمرحبا ,لدي مشكلة في حذف الحساب`
  String get firstMockMessage {
    return Intl.message(
      'الرسالة الأولى ،\nمرحبا ,لدي مشكلة في حذف الحساب',
      name: 'firstMockMessage',
      desc: '',
      args: [],
    );
  }

  /// `الرجاء حل المشكلة`
  String get secondMockMessage {
    return Intl.message(
      'الرجاء حل المشكلة',
      name: 'secondMockMessage',
      desc: '',
      args: [],
    );
  }

  /// `الرد الاول ،\nأمهلني بضع دقائق لفهم مشكلتك`
  String get thirdMockMessage {
    return Intl.message(
      'الرد الاول ،\nأمهلني بضع دقائق لفهم مشكلتك',
      name: 'thirdMockMessage',
      desc: '',
      args: [],
    );
  }

  /// `تم استلام رسالتك بنجاح. سيقوم ممثل الدعم الفني بمتابعة طلبك والرد عليك في أقرب وقت ممكن.`
  String get supportAutoReply {
    return Intl.message(
      'تم استلام رسالتك بنجاح. سيقوم ممثل الدعم الفني بمتابعة طلبك والرد عليك في أقرب وقت ممكن.',
      name: 'supportAutoReply',
      desc: '',
      args: [],
    );
  }

  /// `20 مارس`
  String get mockDate {
    return Intl.message(
      '20 مارس',
      name: 'mockDate',
      desc: '',
      args: [],
    );
  }

  /// `نشط`
  String get active {
    return Intl.message(
      'نشط',
      name: 'active',
      desc: '',
      args: [],
    );
  }

  /// `الإعدادات`
  String get settings {
    return Intl.message(
      'الإعدادات',
      name: 'settings',
      desc: '',
      args: [],
    );
  }

  /// `مفعّلة`
  String get enabled {
    return Intl.message(
      'مفعّلة',
      name: 'enabled',
      desc: '',
      args: [],
    );
  }

  /// `معطّلة`
  String get disabled {
    return Intl.message(
      'معطّلة',
      name: 'disabled',
      desc: '',
      args: [],
    );
  }

  /// `تم تفعيل الإشعارات بنجاح.`
  String get notificationsEnabledSuccess {
    return Intl.message(
      'تم تفعيل الإشعارات بنجاح.',
      name: 'notificationsEnabledSuccess',
      desc: '',
      args: [],
    );
  }

  /// `تم تعطيل الإشعارات مؤقتاً.`
  String get notificationsDisabledSuccess {
    return Intl.message(
      'تم تعطيل الإشعارات مؤقتاً.',
      name: 'notificationsDisabledSuccess',
      desc: '',
      args: [],
    );
  }

  /// `الخدمات`
  String get services {
    return Intl.message(
      'الخدمات',
      name: 'services',
      desc: '',
      args: [],
    );
  }

  /// `فرص التدريب الميداني`
  String get fieldTrainingOpportunities {
    return Intl.message(
      'فرص التدريب الميداني',
      name: 'fieldTrainingOpportunities',
      desc: '',
      args: [],
    );
  }

  /// `للإستكشاف`
  String get toExplore {
    return Intl.message(
      'للإستكشاف',
      name: 'toExplore',
      desc: '',
      args: [],
    );
  }

  /// `لحظات Sparko`
  String get sparkoMoments {
    return Intl.message(
      'لحظات Sparko',
      name: 'sparkoMoments',
      desc: '',
      args: [],
    );
  }

  /// `المجتمع والصور`
  String get communityAndPhotos {
    return Intl.message(
      'المجتمع والصور',
      name: 'communityAndPhotos',
      desc: '',
      args: [],
    );
  }

  /// `عن Sparko`
  String get aboutSparko {
    return Intl.message(
      'عن Sparko',
      name: 'aboutSparko',
      desc: '',
      args: [],
    );
  }

  /// `تواصل معنا`
  String get contactUs {
    return Intl.message(
      'تواصل معنا',
      name: 'contactUs',
      desc: '',
      args: [],
    );
  }

  /// `اختيار اللغة`
  String get selectLanguage {
    return Intl.message(
      'اختيار اللغة',
      name: 'selectLanguage',
      desc: '',
      args: [],
    );
  }

  /// `العربية`
  String get arabic {
    return Intl.message(
      'العربية',
      name: 'arabic',
      desc: '',
      args: [],
    );
  }

  /// `الافتراضي • Arabic`
  String get arabicDefault {
    return Intl.message(
      'الافتراضي • Arabic',
      name: 'arabicDefault',
      desc: '',
      args: [],
    );
  }

  /// `اللغة الإنجليزية ستتوفر قريباً في التحديث القادم.`
  String get englishComingSoon {
    return Intl.message(
      'اللغة الإنجليزية ستتوفر قريباً في التحديث القادم.',
      name: 'englishComingSoon',
      desc: '',
      args: [],
    );
  }

  /// `English`
  String get english {
    return Intl.message(
      'English',
      name: 'english',
      desc: '',
      args: [],
    );
  }

  /// `الإنجليزية • قريباً`
  String get englishSoon {
    return Intl.message(
      'الإنجليزية • قريباً',
      name: 'englishSoon',
      desc: '',
      args: [],
    );
  }

  /// `التطبيق مُصمّم بالعربية بشكل افتراضي. دعم الإنجليزية سيكون متاحًا في التحديث القادم.`
  String get languageWarning {
    return Intl.message(
      'التطبيق مُصمّم بالعربية بشكل افتراضي. دعم الإنجليزية سيكون متاحًا في التحديث القادم.',
      name: 'languageWarning',
      desc: '',
      args: [],
    );
  }

  /// `تفضيلات الخصوصية في لحظات Sparko`
  String get privacyPreferences {
    return Intl.message(
      'تفضيلات الخصوصية في لحظات Sparko',
      name: 'privacyPreferences',
      desc: '',
      args: [],
    );
  }

  /// `إخفاء هويتي في لحظات Sparko`
  String get hideIdentity {
    return Intl.message(
      'إخفاء هويتي في لحظات Sparko',
      name: 'hideIdentity',
      desc: '',
      args: [],
    );
  }

  /// `تظهر باسم "مستخدم مجهول" في المحتوى`
  String get hideIdentitySubtitle {
    return Intl.message(
      'تظهر باسم "مستخدم مجهول" في المحتوى',
      name: 'hideIdentitySubtitle',
      desc: '',
      args: [],
    );
  }

  /// `تم تفعيل إخفاء الهوية بنجاح.`
  String get hideIdentityEnabled {
    return Intl.message(
      'تم تفعيل إخفاء الهوية بنجاح.',
      name: 'hideIdentityEnabled',
      desc: '',
      args: [],
    );
  }

  /// `تم إلغاء إخفاء الهوية.`
  String get hideIdentityDisabled {
    return Intl.message(
      'تم إلغاء إخفاء الهوية.',
      name: 'hideIdentityDisabled',
      desc: '',
      args: [],
    );
  }

  /// `السماح بالصور داخل التقرير النهائي`
  String get allowPhotos {
    return Intl.message(
      'السماح بالصور داخل التقرير النهائي',
      name: 'allowPhotos',
      desc: '',
      args: [],
    );
  }

  /// `تضمين صورك في التقرير الرسمي`
  String get allowPhotosSubtitle {
    return Intl.message(
      'تضمين صورك في التقرير الرسمي',
      name: 'allowPhotosSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `تم تفعيل السماح بتضمين الصور.`
  String get allowPhotosEnabled {
    return Intl.message(
      'تم تفعيل السماح بتضمين الصور.',
      name: 'allowPhotosEnabled',
      desc: '',
      args: [],
    );
  }

  /// `تم إلغاء السماح بتضمين الصور.`
  String get allowPhotosDisabled {
    return Intl.message(
      'تم إلغاء السماح بتضمين الصور.',
      name: 'allowPhotosDisabled',
      desc: '',
      args: [],
    );
  }

  /// `إدارة الصلاحيات`
  String get managePermissions {
    return Intl.message(
      'إدارة الصلاحيات',
      name: 'managePermissions',
      desc: '',
      args: [],
    );
  }

  /// `الكاميرا`
  String get camera {
    return Intl.message(
      'الكاميرا',
      name: 'camera',
      desc: '',
      args: [],
    );
  }

  /// `التقاط الصور والفيديو`
  String get cameraSubtitle {
    return Intl.message(
      'التقاط الصور والفيديو',
      name: 'cameraSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `الصور والمعرض`
  String get photos {
    return Intl.message(
      'الصور والمعرض',
      name: 'photos',
      desc: '',
      args: [],
    );
  }

  /// `الوصول لصور الجهاز`
  String get photosSubtitle {
    return Intl.message(
      'الوصول لصور الجهاز',
      name: 'photosSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `تلقّي تنبيهات Sparko`
  String get notificationsSubtitle {
    return Intl.message(
      'تلقّي تنبيهات Sparko',
      name: 'notificationsSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `مسموح`
  String get allowed {
    return Intl.message(
      'مسموح',
      name: 'allowed',
      desc: '',
      args: [],
    );
  }

  /// `محادثة مباشرة`
  String get liveChat {
    return Intl.message(
      'محادثة مباشرة',
      name: 'liveChat',
      desc: '',
      args: [],
    );
  }

  /// `متاح 9 ص – 5 م`
  String get liveChatHours {
    return Intl.message(
      'متاح 9 ص – 5 م',
      name: 'liveChatHours',
      desc: '',
      args: [],
    );
  }

  /// `فتح المحادثة`
  String get openChat {
    return Intl.message(
      'فتح المحادثة',
      name: 'openChat',
      desc: '',
      args: [],
    );
  }

  /// `الإيميل الإلكتروني`
  String get emailSupport {
    return Intl.message(
      'الإيميل الإلكتروني',
      name: 'emailSupport',
      desc: '',
      args: [],
    );
  }

  /// `إرسال بريد`
  String get sendEmail {
    return Intl.message(
      'إرسال بريد',
      name: 'sendEmail',
      desc: '',
      args: [],
    );
  }

  /// `جاري فتح تطبيق البريد للإرسال إلى support@sparko.sa...`
  String get openingEmailApp {
    return Intl.message(
      'جاري فتح تطبيق البريد للإرسال إلى support@sparko.sa...',
      name: 'openingEmailApp',
      desc: '',
      args: [],
    );
  }

  /// `الاتصال الهاتفي`
  String get phoneSupport {
    return Intl.message(
      'الاتصال الهاتفي',
      name: 'phoneSupport',
      desc: '',
      args: [],
    );
  }

  /// `اتصل الآن`
  String get callNow {
    return Intl.message(
      'اتصل الآن',
      name: 'callNow',
      desc: '',
      args: [],
    );
  }

  /// `جاري تحضير الاتصال الهاتفي بالرقم 920-XXX-XXXX...`
  String get preparingPhoneCall {
    return Intl.message(
      'جاري تحضير الاتصال الهاتفي بالرقم 920-XXX-XXXX...',
      name: 'preparingPhoneCall',
      desc: '',
      args: [],
    );
  }

  /// `تذاكر الدعم`
  String get supportTicketsTab {
    return Intl.message(
      'تذاكر الدعم',
      name: 'supportTicketsTab',
      desc: '',
      args: [],
    );
  }

  /// `تذكرة تعديل بيانات`
  String get supportTicketEditDataTitle {
    return Intl.message(
      'تذكرة تعديل بيانات',
      name: 'supportTicketEditDataTitle',
      desc: '',
      args: [],
    );
  }

  /// `تذكرة احتاج مساعدة`
  String get supportTicketNeedHelpTitle {
    return Intl.message(
      'تذكرة احتاج مساعدة',
      name: 'supportTicketNeedHelpTitle',
      desc: '',
      args: [],
    );
  }

  /// `تاريخ التذكرة`
  String get ticketDateLabel {
    return Intl.message(
      'تاريخ التذكرة',
      name: 'ticketDateLabel',
      desc: '',
      args: [],
    );
  }

  /// `نشط`
  String get ticketStatusActive {
    return Intl.message(
      'نشط',
      name: 'ticketStatusActive',
      desc: '',
      args: [],
    );
  }

  /// `منتهي`
  String get ticketStatusExpired {
    return Intl.message(
      'منتهي',
      name: 'ticketStatusExpired',
      desc: '',
      args: [],
    );
  }

  /// `انشاء تذكرة جديدة`
  String get createNewTicket {
    return Intl.message(
      'انشاء تذكرة جديدة',
      name: 'createNewTicket',
      desc: '',
      args: [],
    );
  }

  /// `جاري تجهيز إنشاء تذكرة جديدة...`
  String get supportTicketComingSoon {
    return Intl.message(
      'جاري تجهيز إنشاء تذكرة جديدة...',
      name: 'supportTicketComingSoon',
      desc: '',
      args: [],
    );
  }

  /// `تحديث الصورة الشخصية قريباً في الإصدار القادم...`
  String get editProfilePicSoon {
    return Intl.message(
      'تحديث الصورة الشخصية قريباً في الإصدار القادم...',
      name: 'editProfilePicSoon',
      desc: '',
      args: [],
    );
  }

  /// `الاسم كامل`
  String get fullName {
    return Intl.message(
      'الاسم كامل',
      name: 'fullName',
      desc: '',
      args: [],
    );
  }

  /// `رقم الهوية الوطنية`
  String get nationalId {
    return Intl.message(
      'رقم الهوية الوطنية',
      name: 'nationalId',
      desc: '',
      args: [],
    );
  }

  /// `ID Sparko`
  String get spkId {
    return Intl.message(
      'ID Sparko',
      name: 'spkId',
      desc: '',
      args: [],
    );
  }

  /// `رقم الجوال`
  String get mobileNumber {
    return Intl.message(
      'رقم الجوال',
      name: 'mobileNumber',
      desc: '',
      args: [],
    );
  }

  /// `الإيميل الإلكتروني`
  String get email {
    return Intl.message(
      'الإيميل الإلكتروني',
      name: 'email',
      desc: '',
      args: [],
    );
  }

  /// `الدولة`
  String get country {
    return Intl.message(
      'الدولة',
      name: 'country',
      desc: '',
      args: [],
    );
  }

  /// `اختر الدولة`
  String get selectCountry {
    return Intl.message(
      'اختر الدولة',
      name: 'selectCountry',
      desc: '',
      args: [],
    );
  }

  /// `المدينة`
  String get city {
    return Intl.message(
      'المدينة',
      name: 'city',
      desc: '',
      args: [],
    );
  }

  /// `اختر المدينة`
  String get selectCity {
    return Intl.message(
      'اختر المدينة',
      name: 'selectCity',
      desc: '',
      args: [],
    );
  }

  /// `التخصص الجامعي`
  String get universityMajor {
    return Intl.message(
      'التخصص الجامعي',
      name: 'universityMajor',
      desc: '',
      args: [],
    );
  }

  /// `اختر التخصص الجامعي`
  String get selectUniversityMajor {
    return Intl.message(
      'اختر التخصص الجامعي',
      name: 'selectUniversityMajor',
      desc: '',
      args: [],
    );
  }

  /// `يُركّز التدريب على`
  String get trainingFocus {
    return Intl.message(
      'يُركّز التدريب على',
      name: 'trainingFocus',
      desc: '',
      args: [],
    );
  }

  /// `تصنيفك`
  String get classification {
    return Intl.message(
      'تصنيفك',
      name: 'classification',
      desc: '',
      args: [],
    );
  }

  /// `الجهة التي تنتسب اليها`
  String get affiliation {
    return Intl.message(
      'الجهة التي تنتسب اليها',
      name: 'affiliation',
      desc: '',
      args: [],
    );
  }

  /// `التخصص الحالي`
  String get currentMajor {
    return Intl.message(
      'التخصص الحالي',
      name: 'currentMajor',
      desc: '',
      args: [],
    );
  }

  /// `تدريب في مجال تخصصك`
  String get currentMajorDesc {
    return Intl.message(
      'تدريب في مجال تخصصك',
      name: 'currentMajorDesc',
      desc: '',
      args: [],
    );
  }

  /// `تخصص أخر`
  String get otherMajor {
    return Intl.message(
      'تخصص أخر',
      name: 'otherMajor',
      desc: '',
      args: [],
    );
  }

  /// `إستكشاف مجالات مختلفة`
  String get otherMajorDesc {
    return Intl.message(
      'إستكشاف مجالات مختلفة',
      name: 'otherMajorDesc',
      desc: '',
      args: [],
    );
  }

  /// `تحديث البيانات`
  String get updateData {
    return Intl.message(
      'تحديث البيانات',
      name: 'updateData',
      desc: '',
      args: [],
    );
  }

  /// `جاري تحديث بيانات الحساب...`
  String get updatingAccountData {
    return Intl.message(
      'جاري تحديث بيانات الحساب...',
      name: 'updatingAccountData',
      desc: '',
      args: [],
    );
  }

  /// `تم تحديث البيانات بنجاح.`
  String get dataUpdatedSuccess {
    return Intl.message(
      'تم تحديث البيانات بنجاح.',
      name: 'dataUpdatedSuccess',
      desc: '',
      args: [],
    );
  }

  /// `مرحباً بك في سباركو`
  String get basicDataTitle {
    return Intl.message(
      'مرحباً بك في سباركو',
      name: 'basicDataTitle',
      desc: '',
      args: [],
    );
  }

  /// `أنشئ حسابك للبدء في رحلتك المهنية`
  String get basicDataSubtitle {
    return Intl.message(
      'أنشئ حسابك للبدء في رحلتك المهنية',
      name: 'basicDataSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `اختر الدولة`
  String get selectCountryTitle {
    return Intl.message(
      'اختر الدولة',
      name: 'selectCountryTitle',
      desc: '',
      args: [],
    );
  }

  /// `ابحث عن دولة...`
  String get countrySearchHint {
    return Intl.message(
      'ابحث عن دولة...',
      name: 'countrySearchHint',
      desc: '',
      args: [],
    );
  }

  /// `الاسم الكامل`
  String get fullNameLabel {
    return Intl.message(
      'الاسم الكامل',
      name: 'fullNameLabel',
      desc: '',
      args: [],
    );
  }

  /// `الاسم الكامل`
  String get fullNameHint {
    return Intl.message(
      'الاسم الكامل',
      name: 'fullNameHint',
      desc: '',
      args: [],
    );
  }

  /// `رقم الهوية الوطنية / الإقامة`
  String get nationalIdLabel {
    return Intl.message(
      'رقم الهوية الوطنية / الإقامة',
      name: 'nationalIdLabel',
      desc: '',
      args: [],
    );
  }

  /// `رقم الهوية الوطنية / الإقامة`
  String get nationalIdHint {
    return Intl.message(
      'رقم الهوية الوطنية / الإقامة',
      name: 'nationalIdHint',
      desc: '',
      args: [],
    );
  }

  /// `رقم الجوال`
  String get mobileNumberLabel {
    return Intl.message(
      'رقم الجوال',
      name: 'mobileNumberLabel',
      desc: '',
      args: [],
    );
  }

  /// `رقم الجوال`
  String get mobileNumberHint {
    return Intl.message(
      'رقم الجوال',
      name: 'mobileNumberHint',
      desc: '',
      args: [],
    );
  }

  /// `البريد الإلكتروني`
  String get emailLabel {
    return Intl.message(
      'البريد الإلكتروني',
      name: 'emailLabel',
      desc: '',
      args: [],
    );
  }

  /// `البريد الإلكتروني`
  String get emailHint {
    return Intl.message(
      'البريد الإلكتروني',
      name: 'emailHint',
      desc: '',
      args: [],
    );
  }

  /// `كلمة المرور`
  String get passwordLabel {
    return Intl.message(
      'كلمة المرور',
      name: 'passwordLabel',
      desc: '',
      args: [],
    );
  }

  /// `كلمة المرور`
  String get passwordHint {
    return Intl.message(
      'كلمة المرور',
      name: 'passwordHint',
      desc: '',
      args: [],
    );
  }

  /// `تأكيد كلمة المرور`
  String get confirmPasswordLabel {
    return Intl.message(
      'تأكيد كلمة المرور',
      name: 'confirmPasswordLabel',
      desc: '',
      args: [],
    );
  }

  /// `تأكيد كلمة المرور`
  String get confirmPasswordHint {
    return Intl.message(
      'تأكيد كلمة المرور',
      name: 'confirmPasswordHint',
      desc: '',
      args: [],
    );
  }

  /// `الموافقة على `
  String get agreementPrefix {
    return Intl.message(
      'الموافقة على ',
      name: 'agreementPrefix',
      desc: '',
      args: [],
    );
  }

  /// `الشروط والأحكام.`
  String get termsAndConditions {
    return Intl.message(
      'الشروط والأحكام.',
      name: 'termsAndConditions',
      desc: '',
      args: [],
    );
  }

  /// `التالي`
  String get next {
    return Intl.message(
      'التالي',
      name: 'next',
      desc: '',
      args: [],
    );
  }

  /// `جاري المعالجة...`
  String get loading {
    return Intl.message(
      'جاري المعالجة...',
      name: 'loading',
      desc: '',
      args: [],
    );
  }

  /// `جاري إنشاء الحساب...`
  String get createAccountLoading {
    return Intl.message(
      'جاري إنشاء الحساب...',
      name: 'createAccountLoading',
      desc: '',
      args: [],
    );
  }

  /// `تسجيل الدخول`
  String get login {
    return Intl.message(
      'تسجيل الدخول',
      name: 'login',
      desc: '',
      args: [],
    );
  }

  /// `تأكيد الرمز`
  String get verifyOtp {
    return Intl.message(
      'تأكيد الرمز',
      name: 'verifyOtp',
      desc: '',
      args: [],
    );
  }

  /// `تم التحقق من الرمز بنجاح`
  String get otpSuccessMessage {
    return Intl.message(
      'تم التحقق من الرمز بنجاح',
      name: 'otpSuccessMessage',
      desc: '',
      args: [],
    );
  }

  /// `تعذر إعادة الإرسال: رقم الهوية غير متوفر.`
  String get otpNationalIdMissingResend {
    return Intl.message(
      'تعذر إعادة الإرسال: رقم الهوية غير متوفر.',
      name: 'otpNationalIdMissingResend',
      desc: '',
      args: [],
    );
  }

  /// `تعذر التحقق: رقم الهوية غير متوفر.`
  String get otpNationalIdMissingVerify {
    return Intl.message(
      'تعذر التحقق: رقم الهوية غير متوفر.',
      name: 'otpNationalIdMissingVerify',
      desc: '',
      args: [],
    );
  }

  /// `تم تسجيل الدخول بنجاح`
  String get loginSuccessMessage {
    return Intl.message(
      'تم تسجيل الدخول بنجاح',
      name: 'loginSuccessMessage',
      desc: '',
      args: [],
    );
  }

  /// `يرجى الموافقة على الشروط والأحكام للمتابعة`
  String get termsRequiredMessage {
    return Intl.message(
      'يرجى الموافقة على الشروط والأحكام للمتابعة',
      name: 'termsRequiredMessage',
      desc: '',
      args: [],
    );
  }

  /// `البريد الإلكتروني مطلوب`
  String get validationEmailRequired {
    return Intl.message(
      'البريد الإلكتروني مطلوب',
      name: 'validationEmailRequired',
      desc: '',
      args: [],
    );
  }

  /// `صيغة البريد الإلكتروني غير صحيحة`
  String get validationEmailInvalidFormat {
    return Intl.message(
      'صيغة البريد الإلكتروني غير صحيحة',
      name: 'validationEmailInvalidFormat',
      desc: '',
      args: [],
    );
  }

  /// `كلمة المرور مطلوبة`
  String get validationPasswordRequired {
    return Intl.message(
      'كلمة المرور مطلوبة',
      name: 'validationPasswordRequired',
      desc: '',
      args: [],
    );
  }

  /// `كلمة المرور يجب أن تكون 8 أحرف على الأقل`
  String get validationPasswordMinLength {
    return Intl.message(
      'كلمة المرور يجب أن تكون 8 أحرف على الأقل',
      name: 'validationPasswordMinLength',
      desc: '',
      args: [],
    );
  }

  /// `يجب أن تحتوي كلمة المرور على حرف كبير وحرف صغير ورقم ورمز خاص مثل @ أو !`
  String get validationPasswordStrength {
    return Intl.message(
      'يجب أن تحتوي كلمة المرور على حرف كبير وحرف صغير ورقم ورمز خاص مثل @ أو !',
      name: 'validationPasswordStrength',
      desc: '',
      args: [],
    );
  }

  /// `تأكيد كلمة المرور مطلوب`
  String get validationConfirmPasswordRequired {
    return Intl.message(
      'تأكيد كلمة المرور مطلوب',
      name: 'validationConfirmPasswordRequired',
      desc: '',
      args: [],
    );
  }

  /// `كلمتا المرور غير متطابقتين`
  String get validationPasswordsMismatch {
    return Intl.message(
      'كلمتا المرور غير متطابقتين',
      name: 'validationPasswordsMismatch',
      desc: '',
      args: [],
    );
  }

  /// `رقم الجوال مطلوب`
  String get validationPhoneRequired {
    return Intl.message(
      'رقم الجوال مطلوب',
      name: 'validationPhoneRequired',
      desc: '',
      args: [],
    );
  }

  /// `صيغة رقم الجوال غير صحيحة`
  String get validationPhoneInvalidFormat {
    return Intl.message(
      'صيغة رقم الجوال غير صحيحة',
      name: 'validationPhoneInvalidFormat',
      desc: '',
      args: [],
    );
  }

  /// `اسم المستخدم مطلوب`
  String get validationUsernameRequired {
    return Intl.message(
      'اسم المستخدم مطلوب',
      name: 'validationUsernameRequired',
      desc: '',
      args: [],
    );
  }

  /// `اسم المستخدم يجب أن يكون 3 أحرف على الأقل`
  String get validationUsernameMinLength {
    return Intl.message(
      'اسم المستخدم يجب أن يكون 3 أحرف على الأقل',
      name: 'validationUsernameMinLength',
      desc: '',
      args: [],
    );
  }

  /// `اسم المستخدم يجب ألا يزيد عن 20 حرفًا`
  String get validationUsernameMaxLength {
    return Intl.message(
      'اسم المستخدم يجب ألا يزيد عن 20 حرفًا',
      name: 'validationUsernameMaxLength',
      desc: '',
      args: [],
    );
  }

  /// `اسم المستخدم يجب أن يحتوي على أحرف إنجليزية وأرقام وشرطة سفلية فقط`
  String get validationUsernameInvalidChars {
    return Intl.message(
      'اسم المستخدم يجب أن يحتوي على أحرف إنجليزية وأرقام وشرطة سفلية فقط',
      name: 'validationUsernameInvalidChars',
      desc: '',
      args: [],
    );
  }

  /// `الاسم الكامل مطلوب`
  String get validationFullNameRequired {
    return Intl.message(
      'الاسم الكامل مطلوب',
      name: 'validationFullNameRequired',
      desc: '',
      args: [],
    );
  }

  /// `الاسم يجب أن يكون 3 أحرف على الأقل`
  String get validationFullNameMinLength {
    return Intl.message(
      'الاسم يجب أن يكون 3 أحرف على الأقل',
      name: 'validationFullNameMinLength',
      desc: '',
      args: [],
    );
  }

  /// `الاسم يجب ألا يزيد عن 100 حرف`
  String get validationFullNameMaxLength {
    return Intl.message(
      'الاسم يجب ألا يزيد عن 100 حرف',
      name: 'validationFullNameMaxLength',
      desc: '',
      args: [],
    );
  }

  /// `الاسم يجب أن يحتوي على أحرف عربية أو إنجليزية فقط`
  String get validationFullNameInvalidChars {
    return Intl.message(
      'الاسم يجب أن يحتوي على أحرف عربية أو إنجليزية فقط',
      name: 'validationFullNameInvalidChars',
      desc: '',
      args: [],
    );
  }

  /// `الرابط مطلوب`
  String get validationUrlRequired {
    return Intl.message(
      'الرابط مطلوب',
      name: 'validationUrlRequired',
      desc: '',
      args: [],
    );
  }

  /// `صيغة الرابط غير صحيحة`
  String get validationUrlInvalidFormat {
    return Intl.message(
      'صيغة الرابط غير صحيحة',
      name: 'validationUrlInvalidFormat',
      desc: '',
      args: [],
    );
  }

  /// `هذا الحقل مطلوب`
  String get validationFieldRequired {
    return Intl.message(
      'هذا الحقل مطلوب',
      name: 'validationFieldRequired',
      desc: '',
      args: [],
    );
  }

  /// `الرقم مطلوب`
  String get validationNumberRequired {
    return Intl.message(
      'الرقم مطلوب',
      name: 'validationNumberRequired',
      desc: '',
      args: [],
    );
  }

  /// `الرقم غير صحيح`
  String get validationNumberInvalid {
    return Intl.message(
      'الرقم غير صحيح',
      name: 'validationNumberInvalid',
      desc: '',
      args: [],
    );
  }

  /// `التاريخ مطلوب`
  String get validationDateRequired {
    return Intl.message(
      'التاريخ مطلوب',
      name: 'validationDateRequired',
      desc: '',
      args: [],
    );
  }

  /// `صيغة التاريخ غير صحيحة — استخدم يومًا وشهرًا وسنة (مثال: ٠١/٠١/٢٠٢٤)`
  String get validationDateInvalidFormat {
    return Intl.message(
      'صيغة التاريخ غير صحيحة — استخدم يومًا وشهرًا وسنة (مثال: ٠١/٠١/٢٠٢٤)',
      name: 'validationDateInvalidFormat',
      desc: '',
      args: [],
    );
  }

  /// `هذا الحقل مطلوب`
  String get validationArabicTextRequired {
    return Intl.message(
      'هذا الحقل مطلوب',
      name: 'validationArabicTextRequired',
      desc: '',
      args: [],
    );
  }

  /// `يجب أن يحتوي الحقل على حروف عربية فقط`
  String get validationArabicTextOnly {
    return Intl.message(
      'يجب أن يحتوي الحقل على حروف عربية فقط',
      name: 'validationArabicTextOnly',
      desc: '',
      args: [],
    );
  }

  /// `رقم الهوية الوطنية أو الإقامة مطلوب`
  String get validationSaudiIdRequired {
    return Intl.message(
      'رقم الهوية الوطنية أو الإقامة مطلوب',
      name: 'validationSaudiIdRequired',
      desc: '',
      args: [],
    );
  }

  /// `يجب أن يكون الرقم ١٠ أرقام بالضبط`
  String get validationSaudiIdTenDigits {
    return Intl.message(
      'يجب أن يكون الرقم ١٠ أرقام بالضبط',
      name: 'validationSaudiIdTenDigits',
      desc: '',
      args: [],
    );
  }

  /// `رقم الهوية أو الإقامة غير صحيح`
  String get validationSaudiIdInvalid {
    return Intl.message(
      'رقم الهوية أو الإقامة غير صحيح',
      name: 'validationSaudiIdInvalid',
      desc: '',
      args: [],
    );
  }

  /// `يرجى إدخال الاسم`
  String get nameRequired {
    return Intl.message(
      'يرجى إدخال الاسم',
      name: 'nameRequired',
      desc: '',
      args: [],
    );
  }

  /// `يرجى إدخال رقم الهوية`
  String get nationalIdRequired {
    return Intl.message(
      'يرجى إدخال رقم الهوية',
      name: 'nationalIdRequired',
      desc: '',
      args: [],
    );
  }

  /// `يجب أن يكون 10 أرقام`
  String get nationalIdLengthInvalid {
    return Intl.message(
      'يجب أن يكون 10 أرقام',
      name: 'nationalIdLengthInvalid',
      desc: '',
      args: [],
    );
  }

  /// `مطلوب`
  String get mobileNumberRequired {
    return Intl.message(
      'مطلوب',
      name: 'mobileNumberRequired',
      desc: '',
      args: [],
    );
  }

  /// `قصير جداً`
  String get mobileNumberLengthInvalid {
    return Intl.message(
      'قصير جداً',
      name: 'mobileNumberLengthInvalid',
      desc: '',
      args: [],
    );
  }

  /// `يرجى إدخال البريد`
  String get emailRequired {
    return Intl.message(
      'يرجى إدخال البريد',
      name: 'emailRequired',
      desc: '',
      args: [],
    );
  }

  /// `بريد غير صحيح`
  String get emailInvalid {
    return Intl.message(
      'بريد غير صحيح',
      name: 'emailInvalid',
      desc: '',
      args: [],
    );
  }

  /// `يجب أن تكون 8 خانات على الأقل`
  String get passwordLengthInvalid {
    return Intl.message(
      'يجب أن تكون 8 خانات على الأقل',
      name: 'passwordLengthInvalid',
      desc: '',
      args: [],
    );
  }

  /// `كلمتا المرور غير متطابقتين`
  String get confirmPasswordMismatch {
    return Intl.message(
      'كلمتا المرور غير متطابقتين',
      name: 'confirmPasswordMismatch',
      desc: '',
      args: [],
    );
  }

  /// `حدث خطأ غير متوقع، حاول مرة أخرى`
  String get genericError {
    return Intl.message(
      'حدث خطأ غير متوقع، حاول مرة أخرى',
      name: 'genericError',
      desc: '',
      args: [],
    );
  }

  /// `انتهت مهلة الاتصال، حاول مرة أخرى`
  String get errorNetworkTimeout {
    return Intl.message(
      'انتهت مهلة الاتصال، حاول مرة أخرى',
      name: 'errorNetworkTimeout',
      desc: '',
      args: [],
    );
  }

  /// `تعذر الاتصال بالخادم، تحقق من الإنترنت`
  String get errorNetworkUnavailable {
    return Intl.message(
      'تعذر الاتصال بالخادم، تحقق من الإنترنت',
      name: 'errorNetworkUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `حدث خطأ في الشبكة، حاول مرة أخرى`
  String get errorNetworkGeneric {
    return Intl.message(
      'حدث خطأ في الشبكة، حاول مرة أخرى',
      name: 'errorNetworkGeneric',
      desc: '',
      args: [],
    );
  }

  /// `تعذر إكمال الطلب، حاول لاحقًا`
  String get errorServerGeneric {
    return Intl.message(
      'تعذر إكمال الطلب، حاول لاحقًا',
      name: 'errorServerGeneric',
      desc: '',
      args: [],
    );
  }

  /// `بيانات تسجيل الدخول غير صحيحة`
  String get errorInvalidLogin {
    return Intl.message(
      'بيانات تسجيل الدخول غير صحيحة',
      name: 'errorInvalidLogin',
      desc: '',
      args: [],
    );
  }

  /// `البريد الإلكتروني مسجل مسبقًا`
  String get errorEmailAlreadyUsed {
    return Intl.message(
      'البريد الإلكتروني مسجل مسبقًا',
      name: 'errorEmailAlreadyUsed',
      desc: '',
      args: [],
    );
  }

  /// `رمز التحقق غير صحيح`
  String get errorInvalidOtp {
    return Intl.message(
      'رمز التحقق غير صحيح',
      name: 'errorInvalidOtp',
      desc: '',
      args: [],
    );
  }

  /// `مسار غير معروف (وضع تجريبي)`
  String get errorMockUnknownEndpoint {
    return Intl.message(
      'مسار غير معروف (وضع تجريبي)',
      name: 'errorMockUnknownEndpoint',
      desc: '',
      args: [],
    );
  }

  /// `يرجى اختيار تصنيفك للمتابعة`
  String get validationRegistrationClassificationRequired {
    return Intl.message(
      'يرجى اختيار تصنيفك للمتابعة',
      name: 'validationRegistrationClassificationRequired',
      desc: '',
      args: [],
    );
  }

  /// `يرجى اختيار التخصص الدراسي`
  String get validationRegistrationMajorRequired {
    return Intl.message(
      'يرجى اختيار التخصص الدراسي',
      name: 'validationRegistrationMajorRequired',
      desc: '',
      args: [],
    );
  }

  /// `يرجى اختيار مجال التدريب (أحد الخيارين)`
  String get validationRegistrationTrainingFocusRequired {
    return Intl.message(
      'يرجى اختيار مجال التدريب (أحد الخيارين)',
      name: 'validationRegistrationTrainingFocusRequired',
      desc: '',
      args: [],
    );
  }

  /// `نجاح`
  String get registrationSuccessTitle {
    return Intl.message(
      'نجاح',
      name: 'registrationSuccessTitle',
      desc: '',
      args: [],
    );
  }

  /// `تم التحقق من كل البيانات بنجاح!`
  String get registrationSuccessMessage {
    return Intl.message(
      'تم التحقق من كل البيانات بنجاح!',
      name: 'registrationSuccessMessage',
      desc: '',
      args: [],
    );
  }

  /// `المملكة العربية السعودية`
  String get countrySaudiArabia {
    return Intl.message(
      'المملكة العربية السعودية',
      name: 'countrySaudiArabia',
      desc: '',
      args: [],
    );
  }

  /// `مصر`
  String get countryEgypt {
    return Intl.message(
      'مصر',
      name: 'countryEgypt',
      desc: '',
      args: [],
    );
  }

  /// `الإمارات العربية المتحدة`
  String get countryUnitedArabEmirates {
    return Intl.message(
      'الإمارات العربية المتحدة',
      name: 'countryUnitedArabEmirates',
      desc: '',
      args: [],
    );
  }

  /// `الكويت`
  String get countryKuwait {
    return Intl.message(
      'الكويت',
      name: 'countryKuwait',
      desc: '',
      args: [],
    );
  }

  /// `قطر`
  String get countryQatar {
    return Intl.message(
      'قطر',
      name: 'countryQatar',
      desc: '',
      args: [],
    );
  }

  /// `عمان`
  String get countryOman {
    return Intl.message(
      'عمان',
      name: 'countryOman',
      desc: '',
      args: [],
    );
  }

  /// `البحرين`
  String get countryBahrain {
    return Intl.message(
      'البحرين',
      name: 'countryBahrain',
      desc: '',
      args: [],
    );
  }

  /// `الأردن`
  String get countryJordan {
    return Intl.message(
      'الأردن',
      name: 'countryJordan',
      desc: '',
      args: [],
    );
  }

  /// `لبنان`
  String get countryLebanon {
    return Intl.message(
      'لبنان',
      name: 'countryLebanon',
      desc: '',
      args: [],
    );
  }

  /// `المغرب`
  String get countryMorocco {
    return Intl.message(
      'المغرب',
      name: 'countryMorocco',
      desc: '',
      args: [],
    );
  }

  /// `نظامك الوطني للمسارات التدريبية`
  String get selectTrainingFlowTitle {
    return Intl.message(
      'نظامك الوطني للمسارات التدريبية',
      name: 'selectTrainingFlowTitle',
      desc: '',
      args: [],
    );
  }

  /// `منظومة وطنية موثوقة تربط المستفيدين بفرص التدريب الميداني مع إحتساب الخبرة المهنية المعتمدة`
  String get selectTrainingFlowSubtitle {
    return Intl.message(
      'منظومة وطنية موثوقة تربط المستفيدين بفرص التدريب الميداني مع إحتساب الخبرة المهنية المعتمدة',
      name: 'selectTrainingFlowSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `8`
  String get statsCountriesValue {
    return Intl.message(
      '8',
      name: 'statsCountriesValue',
      desc: '',
      args: [],
    );
  }

  /// `دول`
  String get statsCountriesLabel {
    return Intl.message(
      'دول',
      name: 'statsCountriesLabel',
      desc: '',
      args: [],
    );
  }

  /// `+12K`
  String get statsRegisteredValue {
    return Intl.message(
      '+12K',
      name: 'statsRegisteredValue',
      desc: '',
      args: [],
    );
  }

  /// `مستفيد مسجّل`
  String get statsRegisteredLabel {
    return Intl.message(
      'مستفيد مسجّل',
      name: 'statsRegisteredLabel',
      desc: '',
      args: [],
    );
  }

  /// `+500`
  String get statsHostsValue {
    return Intl.message(
      '+500',
      name: 'statsHostsValue',
      desc: '',
      args: [],
    );
  }

  /// `جهة مستضيفة`
  String get statsHostsLabel {
    return Intl.message(
      'جهة مستضيفة',
      name: 'statsHostsLabel',
      desc: '',
      args: [],
    );
  }

  /// `لماذا Sparko؟`
  String get whySparko {
    return Intl.message(
      'لماذا Sparko؟',
      name: 'whySparko',
      desc: '',
      args: [],
    );
  }

  /// `نظام وطني موثوق`
  String get service1Title {
    return Intl.message(
      'نظام وطني موثوق',
      name: 'service1Title',
      desc: '',
      args: [],
    );
  }

  /// `تسهيل التحاق المستفيدين بالفرص في التدريب الميداني، بمعايير عالمية كمرجعاً وطنياً موثوقاً للمسارات المهنية والتدريبية.`
  String get service1Description {
    return Intl.message(
      'تسهيل التحاق المستفيدين بالفرص في التدريب الميداني، بمعايير عالمية كمرجعاً وطنياً موثوقاً للمسارات المهنية والتدريبية.',
      name: 'service1Description',
      desc: '',
      args: [],
    );
  }

  /// `مسارات تدريب ميداني`
  String get service2Title {
    return Intl.message(
      'مسارات تدريب ميداني',
      name: 'service2Title',
      desc: '',
      args: [],
    );
  }

  /// `توفير مسارات تدريبية واضحة ومتنوعة تناسب مختلف المراحل الأكاديمية والمهنية.`
  String get service2Description {
    return Intl.message(
      'توفير مسارات تدريبية واضحة ومتنوعة تناسب مختلف المراحل الأكاديمية والمهنية.',
      name: 'service2Description',
      desc: '',
      args: [],
    );
  }

  /// `خبرة معتمدة وموثّقة`
  String get service3Title {
    return Intl.message(
      'خبرة معتمدة وموثّقة',
      name: 'service3Title',
      desc: '',
      args: [],
    );
  }

  /// `تحتسب الخبرة المهنية للتدريب الميداني بطريقة رقمية معتمدة على مستوى الجهات والمؤسسات.`
  String get service3Description {
    return Intl.message(
      'تحتسب الخبرة المهنية للتدريب الميداني بطريقة رقمية معتمدة على مستوى الجهات والمؤسسات.',
      name: 'service3Description',
      desc: '',
      args: [],
    );
  }

  /// `شبكة جهات واسعة`
  String get service4Title {
    return Intl.message(
      'شبكة جهات واسعة',
      name: 'service4Title',
      desc: '',
      args: [],
    );
  }

  /// `شبكة متكاملة من الشركات والمؤسسات الحكومية في مختلف القطاعات.`
  String get service4Description {
    return Intl.message(
      'شبكة متكاملة من الشركات والمؤسسات الحكومية في مختلف القطاعات.',
      name: 'service4Description',
      desc: '',
      args: [],
    );
  }

  /// `إختر مسارك التدريبي`
  String get buttonSelectTraining {
    return Intl.message(
      'إختر مسارك التدريبي',
      name: 'buttonSelectTraining',
      desc: '',
      args: [],
    );
  }

  /// `ابدء باختيار مسارك التدريبي`
  String get customAppBarStartChoosingTitle {
    return Intl.message(
      'ابدء باختيار مسارك التدريبي',
      name: 'customAppBarStartChoosingTitle',
      desc: '',
      args: [],
    );
  }

  /// `متابعة`
  String get buttonContinue {
    return Intl.message(
      'متابعة',
      name: 'buttonContinue',
      desc: '',
      args: [],
    );
  }

  /// `تفاصيل التدريب التعاوني`
  String get cooperativeTrainingTitle {
    return Intl.message(
      'تفاصيل التدريب التعاوني',
      name: 'cooperativeTrainingTitle',
      desc: '',
      args: [],
    );
  }

  /// `التخصص`
  String get cooperativeTrainingSpecializationLabel {
    return Intl.message(
      'التخصص',
      name: 'cooperativeTrainingSpecializationLabel',
      desc: '',
      args: [],
    );
  }

  /// `التخصص`
  String get cooperativeTrainingSpecializationHint {
    return Intl.message(
      'التخصص',
      name: 'cooperativeTrainingSpecializationHint',
      desc: '',
      args: [],
    );
  }

  /// `نطاق التدريب`
  String get cooperativeTrainingScopeLabel {
    return Intl.message(
      'نطاق التدريب',
      name: 'cooperativeTrainingScopeLabel',
      desc: '',
      args: [],
    );
  }

  /// `نطاق التدريب`
  String get cooperativeTrainingScopeHint {
    return Intl.message(
      'نطاق التدريب',
      name: 'cooperativeTrainingScopeHint',
      desc: '',
      args: [],
    );
  }

  /// `تاريخ البدء المتوقع`
  String get cooperativeTrainingStartDateLabel {
    return Intl.message(
      'تاريخ البدء المتوقع',
      name: 'cooperativeTrainingStartDateLabel',
      desc: '',
      args: [],
    );
  }

  /// `00/00/0000`
  String get cooperativeTrainingStartDateHint {
    return Intl.message(
      '00/00/0000',
      name: 'cooperativeTrainingStartDateHint',
      desc: '',
      args: [],
    );
  }

  /// `المستندات المطلوبة`
  String get cooperativeTrainingDocumentsLabel {
    return Intl.message(
      'المستندات المطلوبة',
      name: 'cooperativeTrainingDocumentsLabel',
      desc: '',
      args: [],
    );
  }

  /// `صورة الهوية الوطنية / الإقامة`
  String get cooperativeTrainingDocumentOne {
    return Intl.message(
      'صورة الهوية الوطنية / الإقامة',
      name: 'cooperativeTrainingDocumentOne',
      desc: '',
      args: [],
    );
  }

  /// `خطاب التوصية من الجهة التي تنتسب إليها`
  String get cooperativeTrainingDocumentTwo {
    return Intl.message(
      'خطاب التوصية من الجهة التي تنتسب إليها',
      name: 'cooperativeTrainingDocumentTwo',
      desc: '',
      args: [],
    );
  }

  /// `السيرة الذاتية CV`
  String get cooperativeTrainingDocumentThree {
    return Intl.message(
      'السيرة الذاتية CV',
      name: 'cooperativeTrainingDocumentThree',
      desc: '',
      args: [],
    );
  }

  /// `حفظ و متابعة`
  String get buttonSaveAndContinue {
    return Intl.message(
      'حفظ و متابعة',
      name: 'buttonSaveAndContinue',
      desc: '',
      args: [],
    );
  }

  /// `التدريب التعاوني`
  String get trainingOptionCooperativeTitle {
    return Intl.message(
      'التدريب التعاوني',
      name: 'trainingOptionCooperativeTitle',
      desc: '',
      args: [],
    );
  }

  /// `تدريب ميداني لطلاب وطالبات الجامعات قبل التخرج، يهدف إلى ربط الدراسة الأكاديمية بالتطبيق العملي داخل الجهات المشاركة، مع توثيق واحتساب الخبرة المهنية بتقارير معتمدة عبر منظومة Sparko.`
  String get trainingOptionCooperativeDescription {
    return Intl.message(
      'تدريب ميداني لطلاب وطالبات الجامعات قبل التخرج، يهدف إلى ربط الدراسة الأكاديمية بالتطبيق العملي داخل الجهات المشاركة، مع توثيق واحتساب الخبرة المهنية بتقارير معتمدة عبر منظومة Sparko.',
      name: 'trainingOptionCooperativeDescription',
      desc: '',
      args: [],
    );
  }

  /// `مرحلة الامتياز`
  String get trainingOptionInternshipTitle {
    return Intl.message(
      'مرحلة الامتياز',
      name: 'trainingOptionInternshipTitle',
      desc: '',
      args: [],
    );
  }

  /// `تدريب ميداني لطلاب وطالبات التخصصات الصحية بعد التخرج، يركّز على التطبيق العملي المكثف وتقييم الأداء المهني، مع توثيق واحتساب الخبرة المهنية رسميًا عبر منظومة Sparko.`
  String get trainingOptionInternshipDescription {
    return Intl.message(
      'تدريب ميداني لطلاب وطالبات التخصصات الصحية بعد التخرج، يركّز على التطبيق العملي المكثف وتقييم الأداء المهني، مع توثيق واحتساب الخبرة المهنية رسميًا عبر منظومة Sparko.',
      name: 'trainingOptionInternshipDescription',
      desc: '',
      args: [],
    );
  }

  /// `التدريب التأهيلي`
  String get trainingOptionQualificationTitle {
    return Intl.message(
      'التدريب التأهيلي',
      name: 'trainingOptionQualificationTitle',
      desc: '',
      args: [],
    );
  }

  /// `تدريب ميداني مخصص لحديثي التخرج أو الباحثين عن عمل، يهدف إلى تطوير المهارات ورفع الجاهزية لسوق العمل، مع توثيق واحتساب الخبرة المهنية، وإتاحة أولوية الترشيح لدى الجهات الرسمية عند توفر الفرص الوظيفية.`
  String get trainingOptionQualificationDescription {
    return Intl.message(
      'تدريب ميداني مخصص لحديثي التخرج أو الباحثين عن عمل، يهدف إلى تطوير المهارات ورفع الجاهزية لسوق العمل، مع توثيق واحتساب الخبرة المهنية، وإتاحة أولوية الترشيح لدى الجهات الرسمية عند توفر الفرص الوظيفية.',
      name: 'trainingOptionQualificationDescription',
      desc: '',
      args: [],
    );
  }

  /// `التدريب المهني`
  String get trainingOptionVocationalTitle {
    return Intl.message(
      'التدريب المهني',
      name: 'trainingOptionVocationalTitle',
      desc: '',
      args: [],
    );
  }

  /// `تدريب ميداني موجَّه للموظفين والموظفات لتطوير الكفاءة المهنية ضمن مسارهم الوظيفي الحالي، يتم من خلاله توثيق التقدم واحتساب الخبرة المهنية عبر منظومة Sparko.`
  String get trainingOptionVocationalDescription {
    return Intl.message(
      'تدريب ميداني موجَّه للموظفين والموظفات لتطوير الكفاءة المهنية ضمن مسارهم الوظيفي الحالي، يتم من خلاله توثيق التقدم واحتساب الخبرة المهنية عبر منظومة Sparko.',
      name: 'trainingOptionVocationalDescription',
      desc: '',
      args: [],
    );
  }

  /// `جاهز للإنضمام إﱃ منظومة⁦Sparko⁩؟`
  String get readyToJoin {
    return Intl.message(
      'جاهز للإنضمام إﱃ منظومة⁦Sparko⁩؟',
      name: 'readyToJoin',
      desc: '',
      args: [],
    );
  }

  /// `أنت اﻵن على بُعد خطوة من الدخول إﱃ منظومة مصممة وفق معايير إحترافية عالمية \nلدعم مسارك المهني والتدريبي ضمن بيئة موثوقة ومنظمة.`
  String get entryDescription {
    return Intl.message(
      'أنت اﻵن على بُعد خطوة من الدخول إﱃ منظومة مصممة وفق معايير إحترافية عالمية \nلدعم مسارك المهني والتدريبي ضمن بيئة موثوقة ومنظمة.',
      name: 'entryDescription',
      desc: '',
      args: [],
    );
  }

  /// `إبدأ الآن`
  String get startNow {
    return Intl.message(
      'إبدأ الآن',
      name: 'startNow',
      desc: '',
      args: [],
    );
  }

  /// `بالمتابعة، أنت توافق على `
  String get byContinuingAgree {
    return Intl.message(
      'بالمتابعة، أنت توافق على ',
      name: 'byContinuingAgree',
      desc: '',
      args: [],
    );
  }

  /// `شروط الاستخدام`
  String get termsOfUse {
    return Intl.message(
      'شروط الاستخدام',
      name: 'termsOfUse',
      desc: '',
      args: [],
    );
  }

  /// ` و `
  String get andWord {
    return Intl.message(
      ' و ',
      name: 'andWord',
      desc: '',
      args: [],
    );
  }

  /// `سياسة الخصوصية`
  String get privacyPolicy {
    return Intl.message(
      'سياسة الخصوصية',
      name: 'privacyPolicy',
      desc: '',
      args: [],
    );
  }

  /// `تخطي`
  String get skip {
    return Intl.message(
      'تخطي',
      name: 'skip',
      desc: '',
      args: [],
    );
  }

  /// `المدة المطلوبة`
  String get cooperativeTrainingDurationLabel {
    return Intl.message(
      'المدة المطلوبة',
      name: 'cooperativeTrainingDurationLabel',
      desc: '',
      args: [],
    );
  }

  /// `بيانات الحساب`
  String get accountDetails {
    return Intl.message(
      'بيانات الحساب',
      name: 'accountDetails',
      desc: '',
      args: [],
    );
  }

  /// `اتفاقية استخدام منظومة`
  String get termsHeaderTitle {
    return Intl.message(
      'اتفاقية استخدام منظومة',
      name: 'termsHeaderTitle',
      desc: '',
      args: [],
    );
  }

  /// `أقر بأني قرأت وأوافق على اتفاقية استخدام منظومة Sparko`
  String get termsAgreedCheckboxLabel {
    return Intl.message(
      'أقر بأني قرأت وأوافق على اتفاقية استخدام منظومة Sparko',
      name: 'termsAgreedCheckboxLabel',
      desc: '',
      args: [],
    );
  }

  /// `يرجى الموافقة على الشروط أولاً`
  String get termsToastMessage {
    return Intl.message(
      'يرجى الموافقة على الشروط أولاً',
      name: 'termsToastMessage',
      desc: '',
      args: [],
    );
  }

  /// `اضغط للرفع أو السحب`
  String get clickToUploadOrDrag {
    return Intl.message(
      'اضغط للرفع أو السحب',
      name: 'clickToUploadOrDrag',
      desc: '',
      args: [],
    );
  }

  /// `اضغط لإضافة ملف`
  String get pressToAddFile {
    return Intl.message(
      'اضغط لإضافة ملف',
      name: 'pressToAddFile',
      desc: '',
      args: [],
    );
  }

  /// `نطاق الاستخدام`
  String get policyScopeTitle {
    return Intl.message(
      'نطاق الاستخدام',
      name: 'policyScopeTitle',
      desc: '',
      args: [],
    );
  }

  /// `تُسخدم منظومة Sparko لتنظيم وإدارة المسارات التدريبية والمهنية، ومتابعة التقدم وإصدار التقارير وفق الأنظمة المعتمدة.`
  String get policyScopeDesc {
    return Intl.message(
      'تُسخدم منظومة Sparko لتنظيم وإدارة المسارات التدريبية والمهنية، ومتابعة التقدم وإصدار التقارير وفق الأنظمة المعتمدة.',
      name: 'policyScopeDesc',
      desc: '',
      args: [],
    );
  }

  /// `الهوية والبيانات`
  String get policyIdentityTitle {
    return Intl.message(
      'الهوية والبيانات',
      name: 'policyIdentityTitle',
      desc: '',
      args: [],
    );
  }

  /// `تلتزم بإدخال بيانات صحيحة ومحدثة، وتتحمل المسؤولية الكاملة عن جميع الأنشطة التي تتم عبر حسابك أو معرفك داخل المنظومة.`
  String get policyIdentityDesc {
    return Intl.message(
      'تلتزم بإدخال بيانات صحيحة ومحدثة، وتتحمل المسؤولية الكاملة عن جميع الأنشطة التي تتم عبر حسابك أو معرفك داخل المنظومة.',
      name: 'policyIdentityDesc',
      desc: '',
      args: [],
    );
  }

  /// `الخصوصية وحماية المعلومات`
  String get policyPrivacyTitle {
    return Intl.message(
      'الخصوصية وحماية المعلومات',
      name: 'policyPrivacyTitle',
      desc: '',
      args: [],
    );
  }

  /// `تُستخدم بياناتك لأغراض تشغيل المنظومة وتحسين خدماتها، وتلتزم Sparko باتخاذ الإجراءات التقنية المناسبة لحماية المعلومات.`
  String get policyPrivacyDesc {
    return Intl.message(
      'تُستخدم بياناتك لأغراض تشغيل المنظومة وتحسين خدماتها، وتلتزم Sparko باتخاذ الإجراءات التقنية المناسبة لحماية المعلومات.',
      name: 'policyPrivacyDesc',
      desc: '',
      args: [],
    );
  }

  /// `الاستخدام المهني`
  String get policyProfessionalTitle {
    return Intl.message(
      'الاستخدام المهني',
      name: 'policyProfessionalTitle',
      desc: '',
      args: [],
    );
  }

  /// `تتعهد باستخدام المنظومة بشكل مسؤول، ويُمنع أي استخدام يسيء للجهات أو يؤثر على مصداقية النظام أو مستخدميه.`
  String get policyProfessionalDesc {
    return Intl.message(
      'تتعهد باستخدام المنظومة بشكل مسؤول، ويُمنع أي استخدام يسيء للجهات أو يؤثر على مصداقية النظام أو مستخدميه.',
      name: 'policyProfessionalDesc',
      desc: '',
      args: [],
    );
  }

  /// `الاشتراكات والخدمات`
  String get policySubscriptionsTitle {
    return Intl.message(
      'الاشتراكات والخدمات',
      name: 'policySubscriptionsTitle',
      desc: '',
      args: [],
    );
  }

  /// `قد تتطلب بعض خدمات Sparko اشتراكًا مدفوعًا وفق السياسات المعتمدة داخل المنظومة.`
  String get policySubscriptionsDesc {
    return Intl.message(
      'قد تتطلب بعض خدمات Sparko اشتراكًا مدفوعًا وفق السياسات المعتمدة داخل المنظومة.',
      name: 'policySubscriptionsDesc',
      desc: '',
      args: [],
    );
  }

  /// `حدود المسؤولية`
  String get policyLiabilityTitle {
    return Intl.message(
      'حدود المسؤولية',
      name: 'policyLiabilityTitle',
      desc: '',
      args: [],
    );
  }

  /// `تعمل Sparko كمنظومة تنظيم وإدارة رقمية، ولا تتحمل مسؤولية القرارات التي تُتخذ بناءً على مخرجات النظام خارج نطاق تشغيله.`
  String get policyLiabilityDesc {
    return Intl.message(
      'تعمل Sparko كمنظومة تنظيم وإدارة رقمية، ولا تتحمل مسؤولية القرارات التي تُتخذ بناءً على مخرجات النظام خارج نطاق تشغيله.',
      name: 'policyLiabilityDesc',
      desc: '',
      args: [],
    );
  }

  /// `تعليق أو إنهاء الحساب`
  String get policySuspensionTitle {
    return Intl.message(
      'تعليق أو إنهاء الحساب',
      name: 'policySuspensionTitle',
      desc: '',
      args: [],
    );
  }

  /// `يحق لإدارة Sparko تعليق أو إيقاف حسابك في حال مخالفة الشروط أو إساءة استخدام المنظومة.`
  String get policySuspensionDesc {
    return Intl.message(
      'يحق لإدارة Sparko تعليق أو إيقاف حسابك في حال مخالفة الشروط أو إساءة استخدام المنظومة.',
      name: 'policySuspensionDesc',
      desc: '',
      args: [],
    );
  }

  /// `التحديثات`
  String get policyUpdatesTitle {
    return Intl.message(
      'التحديثات',
      name: 'policyUpdatesTitle',
      desc: '',
      args: [],
    );
  }

  /// `تحتفظ Sparko بحق تحديث هذه الاتفاقية، ويُعد استمرار استخدامك للمنظومة موافقة على التحديثات.`
  String get policyUpdatesDesc {
    return Intl.message(
      'تحتفظ Sparko بحق تحديث هذه الاتفاقية، ويُعد استمرار استخدامك للمنظومة موافقة على التحديثات.',
      name: 'policyUpdatesDesc',
      desc: '',
      args: [],
    );
  }

  /// `ملاحظات (اختياري)`
  String get notesOptional {
    return Intl.message(
      'ملاحظات (اختياري)',
      name: 'notesOptional',
      desc: '',
      args: [],
    );
  }

  /// `أضف أي ملاحظات للمشرف هنا.....`
  String get notesHint {
    return Intl.message(
      'أضف أي ملاحظات للمشرف هنا.....',
      name: 'notesHint',
      desc: '',
      args: [],
    );
  }

  /// `الرئيسية`
  String get navHome {
    return Intl.message(
      'الرئيسية',
      name: 'navHome',
      desc: '',
      args: [],
    );
  }

  /// `مهامي`
  String get navTasks {
    return Intl.message(
      'مهامي',
      name: 'navTasks',
      desc: '',
      args: [],
    );
  }

  /// `انجازاتي`
  String get navRequests {
    return Intl.message(
      'انجازاتي',
      name: 'navRequests',
      desc: '',
      args: [],
    );
  }

  /// `حسابي`
  String get navProfile {
    return Intl.message(
      'حسابي',
      name: 'navProfile',
      desc: '',
      args: [],
    );
  }

  /// `قريباً في التحديث القادم`
  String get navComingSoon {
    return Intl.message(
      'قريباً في التحديث القادم',
      name: 'navComingSoon',
      desc: '',
      args: [],
    );
  }

  /// `مهام اليوم`
  String get homeTodayTasks {
    return Intl.message(
      'مهام اليوم',
      name: 'homeTodayTasks',
      desc: '',
      args: [],
    );
  }

  /// `لا توجد مهام حالياً`
  String get homeNoTasksToday {
    return Intl.message(
      'لا توجد مهام حالياً',
      name: 'homeNoTasksToday',
      desc: '',
      args: [],
    );
  }

  /// `لست ملتحق ببرنامج تدريب ميداني حالياً`
  String get homeNotEnrolled {
    return Intl.message(
      'لست ملتحق ببرنامج تدريب ميداني حالياً',
      name: 'homeNotEnrolled',
      desc: '',
      args: [],
    );
  }

  /// `المهام`
  String get homeStatTasks {
    return Intl.message(
      'المهام',
      name: 'homeStatTasks',
      desc: '',
      args: [],
    );
  }

  /// `قيد العمل`
  String get homeStatInProgress {
    return Intl.message(
      'قيد العمل',
      name: 'homeStatInProgress',
      desc: '',
      args: [],
    );
  }

  /// `منجز`
  String get homeStatCompleted {
    return Intl.message(
      'منجز',
      name: 'homeStatCompleted',
      desc: '',
      args: [],
    );
  }

  /// `ابدأ مهام اليوم`
  String get homeStartTasks {
    return Intl.message(
      'ابدأ مهام اليوم',
      name: 'homeStartTasks',
      desc: '',
      args: [],
    );
  }

  /// `جاري تشغيل وإعداد مهام اليوم الخاصة بك...`
  String get homeStartTasksMessage {
    return Intl.message(
      'جاري تشغيل وإعداد مهام اليوم الخاصة بك...',
      name: 'homeStartTasksMessage',
      desc: '',
      args: [],
    );
  }

  /// `طالب`
  String get studentLabel {
    return Intl.message(
      'طالب',
      name: 'studentLabel',
      desc: '',
      args: [],
    );
  }

  /// `نشط`
  String get activeStatusText {
    return Intl.message(
      'نشط',
      name: 'activeStatusText',
      desc: '',
      args: [],
    );
  }

  /// `لا توجد بطاقة حالياً`
  String get noCardText {
    return Intl.message(
      'لا توجد بطاقة حالياً',
      name: 'noCardText',
      desc: '',
      args: [],
    );
  }

  /// `يتم إصدار البطاقة بعد الانضمام لبرنامج تدريب`
  String get cardIssuedAfterJoining {
    return Intl.message(
      'يتم إصدار البطاقة بعد الانضمام لبرنامج تدريب',
      name: 'cardIssuedAfterJoining',
      desc: '',
      args: [],
    );
  }

  /// `عرض البطاقة`
  String get showCardButtonText {
    return Intl.message(
      'عرض البطاقة',
      name: 'showCardButtonText',
      desc: '',
      args: [],
    );
  }

  /// `عرض البطاقة التعريفية والرمز الرقمي الخاص بك`
  String get showCardMessage {
    return Intl.message(
      'عرض البطاقة التعريفية والرمز الرقمي الخاص بك',
      name: 'showCardMessage',
      desc: '',
      args: [],
    );
  }

  /// `الإجراءات السريعة`
  String get quickActionsTitle {
    return Intl.message(
      'الإجراءات السريعة',
      name: 'quickActionsTitle',
      desc: '',
      args: [],
    );
  }

  /// `الاعتذارات`
  String get quickActionExcuses {
    return Intl.message(
      'الاعتذارات',
      name: 'quickActionExcuses',
      desc: '',
      args: [],
    );
  }

  /// `جاري فتح صفحة تقديم ومراجعة طلبات الاعتذار...`
  String get quickActionExcusesMessage {
    return Intl.message(
      'جاري فتح صفحة تقديم ومراجعة طلبات الاعتذار...',
      name: 'quickActionExcusesMessage',
      desc: '',
      args: [],
    );
  }

  /// `المجتمع`
  String get quickActionCommunity {
    return Intl.message(
      'المجتمع',
      name: 'quickActionCommunity',
      desc: '',
      args: [],
    );
  }

  /// `جاري الانتقال إلى ساحات النقاش والمجتمع...`
  String get quickActionCommunityMessage {
    return Intl.message(
      'جاري الانتقال إلى ساحات النقاش والمجتمع...',
      name: 'quickActionCommunityMessage',
      desc: '',
      args: [],
    );
  }

  /// `فرص التدريب الميداني`
  String get quickActionOpportunities {
    return Intl.message(
      'فرص التدريب الميداني',
      name: 'quickActionOpportunities',
      desc: '',
      args: [],
    );
  }

  /// `جاري فتح قسم فرص التدريب الميداني المتاحة...`
  String get quickActionOpportunitiesMessage {
    return Intl.message(
      'جاري فتح قسم فرص التدريب الميداني المتاحة...',
      name: 'quickActionOpportunitiesMessage',
      desc: '',
      args: [],
    );
  }

  /// `إنشاء السيرة الذاتية`
  String get quickActionCreateCv {
    return Intl.message(
      'إنشاء السيرة الذاتية',
      name: 'quickActionCreateCv',
      desc: '',
      args: [],
    );
  }

  /// `جاري فتح أداة إنشاء السيرة الذاتية...`
  String get quickActionCreateCvMessage {
    return Intl.message(
      'جاري فتح أداة إنشاء السيرة الذاتية...',
      name: 'quickActionCreateCvMessage',
      desc: '',
      args: [],
    );
  }

  /// `برامج التطوير المساندة`
  String get quickActionDevelopmentPrograms {
    return Intl.message(
      'برامج التطوير المساندة',
      name: 'quickActionDevelopmentPrograms',
      desc: '',
      args: [],
    );
  }

  /// `جاري الانتقال إلى برامج التطوير المساندة...`
  String get quickActionDevelopmentProgramsMessage {
    return Intl.message(
      'جاري الانتقال إلى برامج التطوير المساندة...',
      name: 'quickActionDevelopmentProgramsMessage',
      desc: '',
      args: [],
    );
  }

  /// `خدمات و مميزات`
  String get servicesAndFeatures {
    return Intl.message(
      'خدمات و مميزات',
      name: 'servicesAndFeatures',
      desc: '',
      args: [],
    );
  }

  /// `ماجد بقشان`
  String get mockStudentName {
    return Intl.message(
      'ماجد بقشان',
      name: 'mockStudentName',
      desc: '',
      args: [],
    );
  }

  /// `الأحد، 19 مارس 2026`
  String get mockFullDate {
    return Intl.message(
      'الأحد، 19 مارس 2026',
      name: 'mockFullDate',
      desc: '',
      args: [],
    );
  }

  /// `جامعة الملك سعود`
  String get mockUniversity {
    return Intl.message(
      'جامعة الملك سعود',
      name: 'mockUniversity',
      desc: '',
      args: [],
    );
  }

  /// `شركة الاتصالات السعودية . هندسة برمجيات`
  String get mockSpecialty {
    return Intl.message(
      'شركة الاتصالات السعودية . هندسة برمجيات',
      name: 'mockSpecialty',
      desc: '',
      args: [],
    );
  }

  /// `قائمة مهام اليوم`
  String get tasksTitle {
    return Intl.message(
      'قائمة مهام اليوم',
      name: 'tasksTitle',
      desc: '',
      args: [],
    );
  }

  /// `مكتملة`
  String get taskCompletedText {
    return Intl.message(
      'مكتملة',
      name: 'taskCompletedText',
      desc: '',
      args: [],
    );
  }

  /// `تفاصيل المهمة`
  String get taskDetailsTitle {
    return Intl.message(
      'تفاصيل المهمة',
      name: 'taskDetailsTitle',
      desc: '',
      args: [],
    );
  }

  /// `هدف المهمة`
  String get taskGoal {
    return Intl.message(
      'هدف المهمة',
      name: 'taskGoal',
      desc: '',
      args: [],
    );
  }

  /// `الموعد النهائي`
  String get taskDeadline {
    return Intl.message(
      'الموعد النهائي',
      name: 'taskDeadline',
      desc: '',
      args: [],
    );
  }

  /// `تفاصيل قبول التدريب الميداني`
  String get trainingDetailsTitle {
    return Intl.message(
      'تفاصيل قبول التدريب الميداني',
      name: 'trainingDetailsTitle',
      desc: '',
      args: [],
    );
  }

  /// `المعلومات الأساسية`
  String get trainingDetailsBasicInfo {
    return Intl.message(
      'المعلومات الأساسية',
      name: 'trainingDetailsBasicInfo',
      desc: '',
      args: [],
    );
  }

  /// `اسم البرنامج`
  String get trainingDetailsProgramName {
    return Intl.message(
      'اسم البرنامج',
      name: 'trainingDetailsProgramName',
      desc: '',
      args: [],
    );
  }

  /// `نوع البرنامج`
  String get trainingDetailsProgramType {
    return Intl.message(
      'نوع البرنامج',
      name: 'trainingDetailsProgramType',
      desc: '',
      args: [],
    );
  }

  /// `الجهة المستضيفة`
  String get trainingDetailsHostingOrg {
    return Intl.message(
      'الجهة المستضيفة',
      name: 'trainingDetailsHostingOrg',
      desc: '',
      args: [],
    );
  }

  /// `الجهة الأساسية`
  String get trainingDetailsPrimaryOrg {
    return Intl.message(
      'الجهة الأساسية',
      name: 'trainingDetailsPrimaryOrg',
      desc: '',
      args: [],
    );
  }

  /// `تفاصيل التوقيت`
  String get trainingDetailsTimingDetails {
    return Intl.message(
      'تفاصيل التوقيت',
      name: 'trainingDetailsTimingDetails',
      desc: '',
      args: [],
    );
  }

  /// `تاريخ بدء التدريب`
  String get trainingDetailsStartDate {
    return Intl.message(
      'تاريخ بدء التدريب',
      name: 'trainingDetailsStartDate',
      desc: '',
      args: [],
    );
  }

  /// `تاريخ الانتهاء`
  String get trainingDetailsEndDate {
    return Intl.message(
      'تاريخ الانتهاء',
      name: 'trainingDetailsEndDate',
      desc: '',
      args: [],
    );
  }

  /// `المدة الإجمالية`
  String get trainingDetailsDuration {
    return Intl.message(
      'المدة الإجمالية',
      name: 'trainingDetailsDuration',
      desc: '',
      args: [],
    );
  }

  /// `الموقع والمشرف`
  String get trainingDetailsLocationSupervisor {
    return Intl.message(
      'الموقع والمشرف',
      name: 'trainingDetailsLocationSupervisor',
      desc: '',
      args: [],
    );
  }

  /// `الدولة / المدينة`
  String get trainingDetailsCountryCity {
    return Intl.message(
      'الدولة / المدينة',
      name: 'trainingDetailsCountryCity',
      desc: '',
      args: [],
    );
  }

  /// `العنوان`
  String get trainingDetailsAddress {
    return Intl.message(
      'العنوان',
      name: 'trainingDetailsAddress',
      desc: '',
      args: [],
    );
  }

  /// `موقع التدريب`
  String get trainingDetailsLocation {
    return Intl.message(
      'موقع التدريب',
      name: 'trainingDetailsLocation',
      desc: '',
      args: [],
    );
  }

  /// `اضغط للوصول`
  String get trainingDetailsTapToAccess {
    return Intl.message(
      'اضغط للوصول',
      name: 'trainingDetailsTapToAccess',
      desc: '',
      args: [],
    );
  }

  /// `مشرف مباشر`
  String get trainingDetailsSupervisor {
    return Intl.message(
      'مشرف مباشر',
      name: 'trainingDetailsSupervisor',
      desc: '',
      args: [],
    );
  }

  /// `مقبول`
  String get trainingDetailsAcceptStatus {
    return Intl.message(
      'مقبول',
      name: 'trainingDetailsAcceptStatus',
      desc: '',
      args: [],
    );
  }

  /// `تدريب تعاوني`
  String get trainingDetailsCooperative {
    return Intl.message(
      'تدريب تعاوني',
      name: 'trainingDetailsCooperative',
      desc: '',
      args: [],
    );
  }

  /// `أكمل الدفع`
  String get trainingDetailsContinuePayment {
    return Intl.message(
      'أكمل الدفع',
      name: 'trainingDetailsContinuePayment',
      desc: '',
      args: [],
    );
  }

  /// `إلغاء القبول`
  String get trainingDetailsCancelAcceptance {
    return Intl.message(
      'إلغاء القبول',
      name: 'trainingDetailsCancelAcceptance',
      desc: '',
      args: [],
    );
  }

  /// `تم الغاء قبولك بناء على رغبتك`
  String get trainingDetailsCancellationMessage {
    return Intl.message(
      'تم الغاء قبولك بناء على رغبتك',
      name: 'trainingDetailsCancellationMessage',
      desc: '',
      args: [],
    );
  }

  /// `العودة إلى الرئيسية`
  String get trainingDetailsBackToHome {
    return Intl.message(
      'العودة إلى الرئيسية',
      name: 'trainingDetailsBackToHome',
      desc: '',
      args: [],
    );
  }

  /// `شركة الاتصالات السعودية (stc)`
  String get trainingDetailsCompanyStc {
    return Intl.message(
      'شركة الاتصالات السعودية (stc)',
      name: 'trainingDetailsCompanyStc',
      desc: '',
      args: [],
    );
  }

  /// `إدارة هندسة البرمجيات`
  String get trainingDetailsEngineeringDept {
    return Intl.message(
      'إدارة هندسة البرمجيات',
      name: 'trainingDetailsEngineeringDept',
      desc: '',
      args: [],
    );
  }

  /// `هندسة برمجيات`
  String get trainingDetailsSoftwareEng {
    return Intl.message(
      'هندسة برمجيات',
      name: 'trainingDetailsSoftwareEng',
      desc: '',
      args: [],
    );
  }

  /// `شركة الاتصالات السعودية`
  String get trainingDetailsSaudiTelecom {
    return Intl.message(
      'شركة الاتصالات السعودية',
      name: 'trainingDetailsSaudiTelecom',
      desc: '',
      args: [],
    );
  }

  /// `جامعة الملك سعود`
  String get trainingDetailsKingSaud {
    return Intl.message(
      'جامعة الملك سعود',
      name: 'trainingDetailsKingSaud',
      desc: '',
      args: [],
    );
  }

  /// `المملكة العربية السعودية / الرياض`
  String get trainingDetailsCountryValue {
    return Intl.message(
      'المملكة العربية السعودية / الرياض',
      name: 'trainingDetailsCountryValue',
      desc: '',
      args: [],
    );
  }

  /// `برج المملكة، طريق الملك فهد، الرياض`
  String get trainingDetailsAddressValue {
    return Intl.message(
      'برج المملكة، طريق الملك فهد، الرياض',
      name: 'trainingDetailsAddressValue',
      desc: '',
      args: [],
    );
  }

  /// `م. خالد الشمري`
  String get trainingDetailsSupervisorValue {
    return Intl.message(
      'م. خالد الشمري',
      name: 'trainingDetailsSupervisorValue',
      desc: '',
      args: [],
    );
  }

  /// `01/03/2026`
  String get trainingDetailsStartDateValue {
    return Intl.message(
      '01/03/2026',
      name: 'trainingDetailsStartDateValue',
      desc: '',
      args: [],
    );
  }

  /// `01/06/2026`
  String get trainingDetailsEndDateValue {
    return Intl.message(
      '01/06/2026',
      name: 'trainingDetailsEndDateValue',
      desc: '',
      args: [],
    );
  }

  /// `3 أشهر`
  String get trainingDetailsDurationValue {
    return Intl.message(
      '3 أشهر',
      name: 'trainingDetailsDurationValue',
      desc: '',
      args: [],
    );
  }

  /// `الحالة`
  String get taskStatus {
    return Intl.message(
      'الحالة',
      name: 'taskStatus',
      desc: '',
      args: [],
    );
  }

  /// `خطوات التنفيذ`
  String get taskSteps {
    return Intl.message(
      'خطوات التنفيذ',
      name: 'taskSteps',
      desc: '',
      args: [],
    );
  }

  /// `المخرج المتوقع`
  String get taskDeliverable {
    return Intl.message(
      'المخرج المتوقع',
      name: 'taskDeliverable',
      desc: '',
      args: [],
    );
  }

  /// `تتبقى ساعتان فقط على موعد التسليم النهائي، يرجى الإسراع في إكمال المهمة.`
  String get taskDeadlineWarning {
    return Intl.message(
      'تتبقى ساعتان فقط على موعد التسليم النهائي، يرجى الإسراع في إكمال المهمة.',
      name: 'taskDeadlineWarning',
      desc: '',
      args: [],
    );
  }

  /// `رفع / تسليم المهمة`
  String get taskSubmitButtonText {
    return Intl.message(
      'رفع / تسليم المهمة',
      name: 'taskSubmitButtonText',
      desc: '',
      args: [],
    );
  }

  /// `مكتملة`
  String get taskStatusCompleted {
    return Intl.message(
      'مكتملة',
      name: 'taskStatusCompleted',
      desc: '',
      args: [],
    );
  }

  /// `قيد العمل`
  String get taskStatusInProgress {
    return Intl.message(
      'قيد العمل',
      name: 'taskStatusInProgress',
      desc: '',
      args: [],
    );
  }

  /// `تسليم المهمة`
  String get taskSubmissionTitle {
    return Intl.message(
      'تسليم المهمة',
      name: 'taskSubmissionTitle',
      desc: '',
      args: [],
    );
  }

  /// `تأكيد التسليم`
  String get confirmSubmissionButtonText {
    return Intl.message(
      'تأكيد التسليم',
      name: 'confirmSubmissionButtonText',
      desc: '',
      args: [],
    );
  }

  /// `برجاء اختيار ملف تسليم المهمة أولاً للرفع.`
  String get pleaseSelectFileFirst {
    return Intl.message(
      'برجاء اختيار ملف تسليم المهمة أولاً للرفع.',
      name: 'pleaseSelectFileFirst',
      desc: '',
      args: [],
    );
  }

  /// `لا يمكن تسليم المهمة! يرجى تصحيح الخطأ ورفع صيغة مدعومة.`
  String get cannotSubmitFileError {
    return Intl.message(
      'لا يمكن تسليم المهمة! يرجى تصحيح الخطأ ورفع صيغة مدعومة.',
      name: 'cannotSubmitFileError',
      desc: '',
      args: [],
    );
  }

  /// `تم التسليم بنجاح`
  String get submittedSuccessfully {
    return Intl.message(
      'تم التسليم بنجاح',
      name: 'submittedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `تم ارسال تذكرة ،`
  String get ticketSentSuccessTitle {
    return Intl.message(
      'تم ارسال تذكرة ،',
      name: 'ticketSentSuccessTitle',
      desc: '',
      args: [],
    );
  }

  /// `جاري المعالجة من قبل الموظف المختص`
  String get ticketSentSuccessSubtitle {
    return Intl.message(
      'جاري المعالجة من قبل الموظف المختص',
      name: 'ticketSentSuccessSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `تم إرسال تسليم المهمة للمشرف بنجاح.`
  String get submissionSentToSupervisor {
    return Intl.message(
      'تم إرسال تسليم المهمة للمشرف بنجاح.',
      name: 'submissionSentToSupervisor',
      desc: '',
      args: [],
    );
  }

  /// `رفع ملف المهمة`
  String get uploadTaskFileTitle {
    return Intl.message(
      'رفع ملف المهمة',
      name: 'uploadTaskFileTitle',
      desc: '',
      args: [],
    );
  }

  /// `يرجى اختيار ملف للمحاكاة وتجربة الحالات المطلوبة:`
  String get simulatedFilePickerSubtitle {
    return Intl.message(
      'يرجى اختيار ملف للمحاكاة وتجربة الحالات المطلوبة:',
      name: 'simulatedFilePickerSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `محاكاة صيغة ملف غير مدعوم مع تنبيه خطأ برتقالي`
  String get simulatedCase1Subtitle {
    return Intl.message(
      'محاكاة صيغة ملف غير مدعوم مع تنبيه خطأ برتقالي',
      name: 'simulatedCase1Subtitle',
      desc: '',
      args: [],
    );
  }

  /// `محاكاة تصميم ممركز بدون زر حذف (حالة نجاح)`
  String get simulatedCase2Subtitle {
    return Intl.message(
      'محاكاة تصميم ممركز بدون زر حذف (حالة نجاح)',
      name: 'simulatedCase2Subtitle',
      desc: '',
      args: [],
    );
  }

  /// `تقرير_التدريب_النهائي.pdf`
  String get simulatedCase3FileName {
    return Intl.message(
      'تقرير_التدريب_النهائي.pdf',
      name: 'simulatedCase3FileName',
      desc: '',
      args: [],
    );
  }

  /// `محاكاة تصميم كامل مع زر حذف على اليسار وعلامة صح على اليمين`
  String get simulatedCase3Subtitle {
    return Intl.message(
      'محاكاة تصميم كامل مع زر حذف على اليسار وعلامة صح على اليمين',
      name: 'simulatedCase3Subtitle',
      desc: '',
      args: [],
    );
  }

  /// `رفع الملفات`
  String get pdfPickerTitle {
    return Intl.message(
      'رفع الملفات',
      name: 'pdfPickerTitle',
      desc: '',
      args: [],
    );
  }

  /// `اضغط للتصفح أو اسحب الملف هنا`
  String get pdfPickerSubtitle {
    return Intl.message(
      'اضغط للتصفح أو اسحب الملف هنا',
      name: 'pdfPickerSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `الملف غير مدعوم برجاء التأكد من الصيغة والمحاولة مرة أخرى.`
  String get pdfPickerUnsupportedWarning {
    return Intl.message(
      'الملف غير مدعوم برجاء التأكد من الصيغة والمحاولة مرة أخرى.',
      name: 'pdfPickerUnsupportedWarning',
      desc: '',
      args: [],
    );
  }

  /// `م`
  String get mockStudentInitials {
    return Intl.message(
      'م',
      name: 'mockStudentInitials',
      desc: '',
      args: [],
    );
  }

  /// `إدارة كلمة المرور`
  String get managePassword {
    return Intl.message(
      'إدارة كلمة المرور',
      name: 'managePassword',
      desc: '',
      args: [],
    );
  }

  /// `مراجعة توثيق API الداخلي`
  String get task1Title {
    return Intl.message(
      'مراجعة توثيق API الداخلي',
      name: 'task1Title',
      desc: '',
      args: [],
    );
  }

  /// `10:00 ص`
  String get task1Time {
    return Intl.message(
      '10:00 ص',
      name: 'task1Time',
      desc: '',
      args: [],
    );
  }

  /// `خفيفة`
  String get task1Category {
    return Intl.message(
      'خفيفة',
      name: 'task1Category',
      desc: '',
      args: [],
    );
  }

  /// `تصميم واجهة Mock لطلب خدمة رقمية`
  String get task2Title {
    return Intl.message(
      'تصميم واجهة Mock لطلب خدمة رقمية',
      name: 'task2Title',
      desc: '',
      args: [],
    );
  }

  /// `11:00 ص`
  String get task2Time {
    return Intl.message(
      '11:00 ص',
      name: 'task2Time',
      desc: '',
      args: [],
    );
  }

  /// `تطبيقية`
  String get task2Category {
    return Intl.message(
      'تطبيقية',
      name: 'task2Category',
      desc: '',
      args: [],
    );
  }

  /// `تحليل تدفق خدمة رقمية واقتراح تحسين`
  String get task3Title {
    return Intl.message(
      'تحليل تدفق خدمة رقمية واقتراح تحسين',
      name: 'task3Title',
      desc: '',
      args: [],
    );
  }

  /// `02:00 م`
  String get task3Time {
    return Intl.message(
      '02:00 م',
      name: 'task3Time',
      desc: '',
      args: [],
    );
  }

  /// `تفكيرية`
  String get task3Category {
    return Intl.message(
      'تفكيرية',
      name: 'task3Category',
      desc: '',
      args: [],
    );
  }

  /// `ربط واجهة Front-End بـ API تجريبي`
  String get task4Title {
    return Intl.message(
      'ربط واجهة Front-End بـ API تجريبي',
      name: 'task4Title',
      desc: '',
      args: [],
    );
  }

  /// `04:00 م`
  String get task4Time {
    return Intl.message(
      '04:00 م',
      name: 'task4Time',
      desc: '',
      args: [],
    );
  }

  /// `تكاملية`
  String get task4Category {
    return Intl.message(
      'تكاملية',
      name: 'task4Category',
      desc: '',
      args: [],
    );
  }

  /// `مراجعة سياسات أمن المعلومات والامتثال التقني.`
  String get task5Title {
    return Intl.message(
      'مراجعة سياسات أمن المعلومات والامتثال التقني.',
      name: 'task5Title',
      desc: '',
      args: [],
    );
  }

  /// `05:00 م`
  String get task5Time {
    return Intl.message(
      '05:00 م',
      name: 'task5Time',
      desc: '',
      args: [],
    );
  }

  /// `معرفية`
  String get task5Category {
    return Intl.message(
      'معرفية',
      name: 'task5Category',
      desc: '',
      args: [],
    );
  }

  /// `إنشاء نموذج تصميمي بسيط لخدمة طلب رقمي داخلي يعكس فهمك لتجربة المستخدم في البيئة الداخلية.`
  String get task2DetailsGoal {
    return Intl.message(
      'إنشاء نموذج تصميمي بسيط لخدمة طلب رقمي داخلي يعكس فهمك لتجربة المستخدم في البيئة الداخلية.',
      name: 'task2DetailsGoal',
      desc: '',
      args: [],
    );
  }

  /// `1. تحديد خدمة رقمية داخلية مناسبة للتصميم.`
  String get task2DetailsStep1 {
    return Intl.message(
      '1. تحديد خدمة رقمية داخلية مناسبة للتصميم.',
      name: 'task2DetailsStep1',
      desc: '',
      args: [],
    );
  }

  /// `2. رسم مخطط تدفق المستخدم (User Flow) يدوياً أو رقمياً.`
  String get task2DetailsStep2 {
    return Intl.message(
      '2. رسم مخطط تدفق المستخدم (User Flow) يدوياً أو رقمياً.',
      name: 'task2DetailsStep2',
      desc: '',
      args: [],
    );
  }

  /// `3. إنشاء wireframe للشاشات الرئيسية (3-5 شاشات).`
  String get task2DetailsStep3 {
    return Intl.message(
      '3. إنشاء wireframe للشاشات الرئيسية (3-5 شاشات).',
      name: 'task2DetailsStep3',
      desc: '',
      args: [],
    );
  }

  /// `4. إضافة تعليقات توضيحية على التصميم.`
  String get task2DetailsStep4 {
    return Intl.message(
      '4. إضافة تعليقات توضيحية على التصميم.',
      name: 'task2DetailsStep4',
      desc: '',
      args: [],
    );
  }

  /// `5. مشاركة التصميم مع المشرف للحصول على ملاحظات.`
  String get task2DetailsStep5 {
    return Intl.message(
      '5. مشاركة التصميم مع المشرف للحصول على ملاحظات.',
      name: 'task2DetailsStep5',
      desc: '',
      args: [],
    );
  }

  /// `ملفات wireframe (PDF أو Figma) مع ملاحظات توضيحية لكل شاشة.`
  String get task2DetailsDeliverable {
    return Intl.message(
      'ملفات wireframe (PDF أو Figma) مع ملاحظات توضيحية لكل شاشة.',
      name: 'task2DetailsDeliverable',
      desc: '',
      args: [],
    );
  }

  /// `إنجاز العمل المطلوب وتوثيقه بشكل تفصيلي للرجوع إليه عند الحاجة وضمان الجودة والامتثال.`
  String get defaultTaskGoal {
    return Intl.message(
      'إنجاز العمل المطلوب وتوثيقه بشكل تفصيلي للرجوع إليه عند الحاجة وضمان الجودة والامتثال.',
      name: 'defaultTaskGoal',
      desc: '',
      args: [],
    );
  }

  /// `1. مراجعة المتمتطلبات الأساسية والمراجع الفنية.`
  String get defaultTaskStep1 {
    return Intl.message(
      '1. مراجعة المتمتطلبات الأساسية والمراجع الفنية.',
      name: 'defaultTaskStep1',
      desc: '',
      args: [],
    );
  }

  /// `2. إعداد خطة العمل المبدئية وتحديد الأولويات.`
  String get defaultTaskStep2 {
    return Intl.message(
      '2. إعداد خطة العمل المبدئية وتحديد الأولويات.',
      name: 'defaultTaskStep2',
      desc: '',
      args: [],
    );
  }

  /// `3. البدء في التنفيذ والتحقق من صحة النتائج تدريجياً.`
  String get defaultTaskStep3 {
    return Intl.message(
      '3. البدء في التنفيذ والتحقق من صحة النتائج تدريجياً.',
      name: 'defaultTaskStep3',
      desc: '',
      args: [],
    );
  }

  /// `4. مراجعة وتدقيق العمل مع زملاء الفريق أو المشرف.`
  String get defaultTaskStep4 {
    return Intl.message(
      '4. مراجعة وتدقيق العمل مع زملاء الفريق أو المشرف.',
      name: 'defaultTaskStep4',
      desc: '',
      args: [],
    );
  }

  /// `5. تقديم التقرير النهائي أو المخرج المطلوب بصورته النهائية.`
  String get defaultTaskStep5 {
    return Intl.message(
      '5. تقديم التقرير النهائي أو المخرج المطلوب بصورته النهائية.',
      name: 'defaultTaskStep5',
      desc: '',
      args: [],
    );
  }

  /// `تقرير فني تفصيلي أو المخرج النهائي المطلوب بصيغة رقمية مناسبة.`
  String get defaultTaskDeliverable {
    return Intl.message(
      'تقرير فني تفصيلي أو المخرج النهائي المطلوب بصيغة رقمية مناسبة.',
      name: 'defaultTaskDeliverable',
      desc: '',
      args: [],
    );
  }

  /// `مهام يوم السبت`
  String get saturdayTasks {
    return Intl.message(
      'مهام يوم السبت',
      name: 'saturdayTasks',
      desc: '',
      args: [],
    );
  }

  /// `مهام يوم الأحد`
  String get sundayTasks {
    return Intl.message(
      'مهام يوم الأحد',
      name: 'sundayTasks',
      desc: '',
      args: [],
    );
  }

  /// `مهام يوم الاثنين`
  String get mondayTasks {
    return Intl.message(
      'مهام يوم الاثنين',
      name: 'mondayTasks',
      desc: '',
      args: [],
    );
  }

  /// `مهام يوم الثلاثاء`
  String get tuesdayTasks {
    return Intl.message(
      'مهام يوم الثلاثاء',
      name: 'tuesdayTasks',
      desc: '',
      args: [],
    );
  }

  /// `مهام يوم الأربعاء`
  String get wednesdayTasks {
    return Intl.message(
      'مهام يوم الأربعاء',
      name: 'wednesdayTasks',
      desc: '',
      args: [],
    );
  }

  /// `مهام يوم الخميس`
  String get thursdayTasks {
    return Intl.message(
      'مهام يوم الخميس',
      name: 'thursdayTasks',
      desc: '',
      args: [],
    );
  }

  /// `تقييم اليوم: جيد`
  String get ratingTodayGood {
    return Intl.message(
      'تقييم اليوم: جيد',
      name: 'ratingTodayGood',
      desc: '',
      args: [],
    );
  }

  /// `"أداءك جيد اليوم، ركز على جودة التسليم"`
  String get ratingTodaySubtext {
    return Intl.message(
      '"أداءك جيد اليوم، ركز على جودة التسليم"',
      name: 'ratingTodaySubtext',
      desc: '',
      args: [],
    );
  }

  /// `تقييم اليوم: لم يتم التقييم بعد`
  String get ratingTodayUnevaluated {
    return Intl.message(
      'تقييم اليوم: لم يتم التقييم بعد',
      name: 'ratingTodayUnevaluated',
      desc: '',
      args: [],
    );
  }

  /// `تفاصيل تقييم اليوم`
  String get evaluationDetailsTitle {
    return Intl.message(
      'تفاصيل تقييم اليوم',
      name: 'evaluationDetailsTitle',
      desc: '',
      args: [],
    );
  }

  /// `التغذية الراجعة feedback`
  String get feedbackTitle {
    return Intl.message(
      'التغذية الراجعة feedback',
      name: 'feedbackTitle',
      desc: '',
      args: [],
    );
  }

  /// `مشرف مباشر`
  String get directSupervisor {
    return Intl.message(
      'مشرف مباشر',
      name: 'directSupervisor',
      desc: '',
      args: [],
    );
  }

  /// `مشارك بالتقييم`
  String get evaluationParticipant {
    return Intl.message(
      'مشارك بالتقييم',
      name: 'evaluationParticipant',
      desc: '',
      args: [],
    );
  }

  /// `ممتاز`
  String get ratingExcellent {
    return Intl.message(
      'ممتاز',
      name: 'ratingExcellent',
      desc: '',
      args: [],
    );
  }

  /// `جيد`
  String get ratingGood {
    return Intl.message(
      'جيد',
      name: 'ratingGood',
      desc: '',
      args: [],
    );
  }

  /// `يحتاج تحسين`
  String get ratingNeedsImprovement {
    return Intl.message(
      'يحتاج تحسين',
      name: 'ratingNeedsImprovement',
      desc: '',
      args: [],
    );
  }

  /// `مهامي`
  String get tasksTitleCenter {
    return Intl.message(
      'مهامي',
      name: 'tasksTitleCenter',
      desc: '',
      args: [],
    );
  }

  /// `بدء التدريب الميداني`
  String get tasksStartPhase {
    return Intl.message(
      'بدء التدريب الميداني',
      name: 'tasksStartPhase',
      desc: '',
      args: [],
    );
  }

  /// `مارس التدريب الميداني`
  String get tasksPracticePhase {
    return Intl.message(
      'مارس التدريب الميداني',
      name: 'tasksPracticePhase',
      desc: '',
      args: [],
    );
  }

  /// `اجتزت التدريب الميداني`
  String get tasksPassedPhase {
    return Intl.message(
      'اجتزت التدريب الميداني',
      name: 'tasksPassedPhase',
      desc: '',
      args: [],
    );
  }

  /// `اسم البرنامج`
  String get tasksProgramName {
    return Intl.message(
      'اسم البرنامج',
      name: 'tasksProgramName',
      desc: '',
      args: [],
    );
  }

  /// `المدة: شهر واحد`
  String get tasksProgramDuration {
    return Intl.message(
      'المدة: شهر واحد',
      name: 'tasksProgramDuration',
      desc: '',
      args: [],
    );
  }

  /// `اجمالي ساعات التدريب: 25 ساعة`
  String get tasksTotalHours {
    return Intl.message(
      'اجمالي ساعات التدريب: 25 ساعة',
      name: 'tasksTotalHours',
      desc: '',
      args: [],
    );
  }

  /// `إصدار التقرير النهائي`
  String get tasksIssueReport {
    return Intl.message(
      'إصدار التقرير النهائي',
      name: 'tasksIssueReport',
      desc: '',
      args: [],
    );
  }

  /// `جاري بدء التدريب الميداني للبرنامج...`
  String get tasksStartTrainingMessage {
    return Intl.message(
      'جاري بدء التدريب الميداني للبرنامج...',
      name: 'tasksStartTrainingMessage',
      desc: '',
      args: [],
    );
  }

  /// `جاري الانتقال إلى لوحة مهام التدريب الميداني...`
  String get tasksPracticeTrainingMessage {
    return Intl.message(
      'جاري الانتقال إلى لوحة مهام التدريب الميداني...',
      name: 'tasksPracticeTrainingMessage',
      desc: '',
      args: [],
    );
  }

  /// `جاري إعداد وتحميل التقرير النهائي للتدريب...`
  String get tasksIssueReportMessage {
    return Intl.message(
      'جاري إعداد وتحميل التقرير النهائي للتدريب...',
      name: 'tasksIssueReportMessage',
      desc: '',
      args: [],
    );
  }

  /// `لقد اجتزت التدريب الميداني بنجاح!`
  String get tasksPassedMessage {
    return Intl.message(
      'لقد اجتزت التدريب الميداني بنجاح!',
      name: 'tasksPassedMessage',
      desc: '',
      args: [],
    );
  }

  /// `قائمة مهام اليوم، {programName}`
  String dailyTasksListHeader(Object programName) {
    return Intl.message(
      'قائمة مهام اليوم، $programName',
      name: 'dailyTasksListHeader',
      desc: '',
      args: [programName],
    );
  }

  /// `01/03/2026`
  String get defaultDate {
    return Intl.message(
      '01/03/2026',
      name: 'defaultDate',
      desc: '',
      args: [],
    );
  }

  /// `المرفقات`
  String get attachmentsTitle {
    return Intl.message(
      'المرفقات',
      name: 'attachmentsTitle',
      desc: '',
      args: [],
    );
  }

  /// `ملاحظات`
  String get notesTitle {
    return Intl.message(
      'ملاحظات',
      name: 'notesTitle',
      desc: '',
      args: [],
    );
  }

  /// `أضف أي ملاحظات ( اختياري )`
  String get notesPlaceholder {
    return Intl.message(
      'أضف أي ملاحظات ( اختياري )',
      name: 'notesPlaceholder',
      desc: '',
      args: [],
    );
  }

  /// `نتيجة تقييم الآداء لهذه المهمة :`
  String get performanceEvaluationTitle {
    return Intl.message(
      'نتيجة تقييم الآداء لهذه المهمة :',
      name: 'performanceEvaluationTitle',
      desc: '',
      args: [],
    );
  }

  /// `لم يتم التقييم بعد`
  String get notEvaluatedYet {
    return Intl.message(
      'لم يتم التقييم بعد',
      name: 'notEvaluatedYet',
      desc: '',
      args: [],
    );
  }

  /// `متأخر`
  String get statusLate {
    return Intl.message(
      'متأخر',
      name: 'statusLate',
      desc: '',
      args: [],
    );
  }

  /// `تقرير التوثيق`
  String get downloadLabel {
    return Intl.message(
      'تقرير التوثيق',
      name: 'downloadLabel',
      desc: '',
      args: [],
    );
  }

  /// `PDF | 2.4 MB`
  String get fileSizePDF {
    return Intl.message(
      'PDF | 2.4 MB',
      name: 'fileSizePDF',
      desc: '',
      args: [],
    );
  }

  /// `سلمت جزء من المستندات يدوي و الجزء الآخر مرفق`
  String get manualSubmissionNotes {
    return Intl.message(
      'سلمت جزء من المستندات يدوي و الجزء الآخر مرفق',
      name: 'manualSubmissionNotes',
      desc: '',
      args: [],
    );
  }

  /// `نوع التذكرة`
  String get ticketType {
    return Intl.message(
      'نوع التذكرة',
      name: 'ticketType',
      desc: '',
      args: [],
    );
  }

  /// `نوع التذكرة`
  String get ticketTypeHint {
    return Intl.message(
      'نوع التذكرة',
      name: 'ticketTypeHint',
      desc: '',
      args: [],
    );
  }

  /// `الوصف`
  String get descriptionLabel {
    return Intl.message(
      'الوصف',
      name: 'descriptionLabel',
      desc: '',
      args: [],
    );
  }

  /// `الوصف`
  String get descriptionHint {
    return Intl.message(
      'الوصف',
      name: 'descriptionHint',
      desc: '',
      args: [],
    );
  }

  /// `ارفاق مستند / صورة`
  String get attachDocumentOrImage {
    return Intl.message(
      'ارفاق مستند / صورة',
      name: 'attachDocumentOrImage',
      desc: '',
      args: [],
    );
  }

  /// `اضغط للتصفح أو اسحب الملف هنا`
  String get clickToBrowseOrDrag {
    return Intl.message(
      'اضغط للتصفح أو اسحب الملف هنا',
      name: 'clickToBrowseOrDrag',
      desc: '',
      args: [],
    );
  }

  /// `لا يوجد مرفقات`
  String get noAttachments {
    return Intl.message(
      'لا يوجد مرفقات',
      name: 'noAttachments',
      desc: '',
      args: [],
    );
  }

  /// `ارسال`
  String get send {
    return Intl.message(
      'ارسال',
      name: 'send',
      desc: '',
      args: [],
    );
  }

  /// `يرجى اختيار نوع التذكرة`
  String get pleaseSelectTicketType {
    return Intl.message(
      'يرجى اختيار نوع التذكرة',
      name: 'pleaseSelectTicketType',
      desc: '',
      args: [],
    );
  }

  /// `يرجى كتابة الوصف`
  String get pleaseEnterDescription {
    return Intl.message(
      'يرجى كتابة الوصف',
      name: 'pleaseEnterDescription',
      desc: '',
      args: [],
    );
  }

  /// `تم إرسال التذكرة بنجاح`
  String get ticketCreatedSuccess {
    return Intl.message(
      'تم إرسال التذكرة بنجاح',
      name: 'ticketCreatedSuccess',
      desc: '',
      args: [],
    );
  }

  /// `تفاصيل التذكرة`
  String get ticketDetails {
    return Intl.message(
      'تفاصيل التذكرة',
      name: 'ticketDetails',
      desc: '',
      args: [],
    );
  }

  /// `الرد على التذكرة`
  String get ticketResponse {
    return Intl.message(
      'الرد على التذكرة',
      name: 'ticketResponse',
      desc: '',
      args: [],
    );
  }

  /// `جاري تحميل {fileName}...`
  String downloading(Object fileName) {
    return Intl.message(
      'جاري تحميل $fileName...',
      name: 'downloading',
      desc: '',
      args: [fileName],
    );
  }

  /// `يرجى تعديل الاسم بالكامل في الحساب الشخصي ليصبح ماجد بقشان وتعديل رقم الجوال الموثق.`
  String get mockEditDataDesc {
    return Intl.message(
      'يرجى تعديل الاسم بالكامل في الحساب الشخصي ليصبح ماجد بقشان وتعديل رقم الجوال الموثق.',
      name: 'mockEditDataDesc',
      desc: '',
      args: [],
    );
  }

  /// `تم استلام طلبك ومراجعته من قبل الدعم الفني، وجاري تعديل البيانات المطلوبة في الحساب.`
  String get mockEditDataReply {
    return Intl.message(
      'تم استلام طلبك ومراجعته من قبل الدعم الفني، وجاري تعديل البيانات المطلوبة في الحساب.',
      name: 'mockEditDataReply',
      desc: '',
      args: [],
    );
  }

  /// `أواجه مشكلة في ظهور المهام اليومية في لوحة التحكم الخاصة بي.`
  String get mockNeedHelpDesc {
    return Intl.message(
      'أواجه مشكلة في ظهور المهام اليومية في لوحة التحكم الخاصة بي.',
      name: 'mockNeedHelpDesc',
      desc: '',
      args: [],
    );
  }

  /// `تم حل المشكلة وتحديث حالة الحساب. يرجى تسجيل الخروج وإعادة الدخول للتطبيق.`
  String get mockNeedHelpReply {
    return Intl.message(
      'تم حل المشكلة وتحديث حالة الحساب. يرجى تسجيل الخروج وإعادة الدخول للتطبيق.',
      name: 'mockNeedHelpReply',
      desc: '',
      args: [],
    );
  }

  /// `قريباً في `
  String get comingSoonIn {
    return Intl.message(
      'قريباً في ',
      name: 'comingSoonIn',
      desc: '',
      args: [],
    );
  }

  /// `العودة للرئيسية`
  String get returnToHome {
    return Intl.message(
      'العودة للرئيسية',
      name: 'returnToHome',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'ar'),
      Locale.fromSubtags(languageCode: 'en'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
