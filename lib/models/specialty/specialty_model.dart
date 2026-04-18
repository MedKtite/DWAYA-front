class SpecialtyModel {
  final String id;
  final String name;
  final String category;

  const SpecialtyModel({
    required this.id,
    required this.name,
    required this.category,
  });

  static const List<SpecialtyModel> all = [
    // Médecine générale
    SpecialtyModel(id: 'general', name: 'Médecin Généraliste', category: 'Médecine générale'),

    // Spécialités médicales
    SpecialtyModel(id: 'cardiology', name: 'Cardiologue', category: 'Spécialités médicales'),
    SpecialtyModel(id: 'dermatology', name: 'Dermatologue', category: 'Spécialités médicales'),
    SpecialtyModel(id: 'endocrinology', name: 'Endocrinologue', category: 'Spécialités médicales'),
    SpecialtyModel(id: 'gastroenterology', name: 'Gastro-entérologue', category: 'Spécialités médicales'),
    SpecialtyModel(id: 'gynecology', name: 'Gynécologue', category: 'Spécialités médicales'),
    SpecialtyModel(id: 'nephrology', name: 'Néphrologue', category: 'Spécialités médicales'),
    SpecialtyModel(id: 'neurology', name: 'Neurologue', category: 'Spécialités médicales'),
    SpecialtyModel(id: 'oncology', name: 'Oncologue', category: 'Spécialités médicales'),
    SpecialtyModel(id: 'ophthalmology', name: 'Ophtalmologue', category: 'Spécialités médicales'),
    SpecialtyModel(id: 'ent', name: 'ORL', category: 'Spécialités médicales'),
    SpecialtyModel(id: 'pediatrics', name: 'Pédiatre', category: 'Spécialités médicales'),
    SpecialtyModel(id: 'pneumology', name: 'Pneumologue', category: 'Spécialités médicales'),
    SpecialtyModel(id: 'psychiatry', name: 'Psychiatre', category: 'Spécialités médicales'),
    SpecialtyModel(id: 'rheumatology', name: 'Rhumatologue', category: 'Spécialités médicales'),
    SpecialtyModel(id: 'urology', name: 'Urologue', category: 'Spécialités médicales'),

    // Chirurgie
    SpecialtyModel(id: 'surgery_general', name: 'Chirurgien Général', category: 'Chirurgie'),
    SpecialtyModel(id: 'surgery_ortho', name: 'Chirurgien Orthopédiste', category: 'Chirurgie'),
    SpecialtyModel(id: 'surgery_cardio', name: 'Chirurgien Cardiaque', category: 'Chirurgie'),
    SpecialtyModel(id: 'surgery_neuro', name: 'Neurochirurgien', category: 'Chirurgie'),

    // Autre
    SpecialtyModel(id: 'other', name: 'Autre', category: 'Autre'),
  ];

  static List<String> get categories =>
      all.map((s) => s.category).toSet().toList();

  static List<SpecialtyModel> byCategory(String category) =>
      all.where((s) => s.category == category).toList();
}
