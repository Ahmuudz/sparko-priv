class RegistrationStepThreeData {
  String? selectedMajor;
  int? selectedTrainingFocus;

  final List<String> majors = [
    'هندسة برمجيات',
    'علوم الحاسب',
    'نظم المعلومات',
    'هندسة الحاسب',
    'الذكاء الاصطناعي',
    'الأمن السيبراني',
    'هندسة الشبكات',
    'إدارة الأعمال',
    'التسويق',
    'المحاسبة',
    'القانون',
    'الطب',
    'الصيدلة',
    'التمريض',
    'الهندسة المدنية',
    'الهندسة الكهربائية',
    'الهندسة الميكانيكية',
    'أخرى',
  ];

  final List<TrainingFocusOption> trainingFocusOptions = [
    const TrainingFocusOption(
      title: 'التخصص الحالي',
      subtitle: 'تدريب في مجال تخصصك',
    ),
    const TrainingFocusOption(
      title: 'تخصص آخر',
      subtitle: 'إستكشاف مجالات مختلفة',
    ),
  ];
}

class TrainingFocusOption {
  const TrainingFocusOption({required this.title, required this.subtitle});

  final String title;
  final String subtitle;
}
