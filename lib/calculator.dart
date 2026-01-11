import 'constants.dart';

// Calculates BMR from height, weight, gender, age (Mifflin‑St Jeor)
class Calculator {
  Calculator(
      {required this.height,
      required this.weight,
      required this.gender,
      required this.age});

  final int height;
  final int weight;
  final Gender gender;
  final int age;

  double _bmr = 0.0;

  // Hitung BMR (kcal/day)
  String calculateBMR() {
    if (gender == Gender.male) {
      // Rumus Mifflin‑St Jeor untuk pria
      _bmr = 10 * weight + 6.25 * height - 5 * age + 5;
    } else {
      // Rumus Mifflin‑St Jeor untuk wanita
      _bmr = 10 * weight + 6.25 * height - 5 * age - 161;
    }
    return _bmr.toStringAsFixed(0);
  }

  // Sederhanakan label hasil (dipakai untuk judul pada halaman hasil)
  String getResult() {
    return 'BMR';
  }

  // Informasi singkat mengenai metode perhitungan
  String getInterpretation() {
    return 'Estimated BMR using the Mifflin-St Jeor equation.';
  }
}
