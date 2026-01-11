import 'package:flutter/material.dart';
import 'package:bmi/components/custom_card.dart';
import 'package:bmi/constants.dart';
import 'package:bmi/components/bottom_button.dart';

// Result page: show BMR and details
class ResultPage extends StatelessWidget {
  const ResultPage(
      {required this.result, required this.bmr, required this.information});

  final String result;
  final String bmr;
  final String information;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BMR CALCULATOR'),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(12.0),
              alignment: Alignment.bottomLeft,
              child: const Text(
                'Your Result',
                style: TextStyle(
                  fontSize: 36.0, // smaller to fit mobile
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Expanded(
            flex: 5,
            child: CustomCard(
              color: activeCardColor,
              cardChild: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    result,
                    style: resultTextStyle,
                  ),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      '$bmr kcal/day',
                      style: bmiTextStyle,
                    ),
                  ),
                  Text(
                    information,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 20.0,
                    ),
                  ),
                  const Divider(
                    color: Colors.white54,
                    thickness: 1,
                  ),
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: ExpansionTile(
                      collapsedIconColor: Colors.white,
                      iconColor: Colors.white,
                      title: const Text(
                        'Details & How to use this result',
                        style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
                      ),
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Basal Metabolic Rate (BMR) estimates the calories your body needs at rest to maintain basic functions (heart, lungs, brain, etc.).\n',
                                style: TextStyle(fontSize: 14.0),
                              ),
                              const SizedBox(height: 8.0),
                              const Text(
                                'This app uses the Mifflin–St Jeor equation:\n\n'
                                'Men: BMR = 10 × weight(kg) + 6.25 × height(cm) - 5 × age + 5\n'
                                'Women: BMR = 10 × weight(kg) + 6.25 × height(cm) - 5 × age - 161\n\n'
                                'Example: If you are a 30-year-old man, 70 kg, 175 cm → BMR ≈ 10*70 + 6.25*175 - 5*30 + 5 = 1663 kcal/day.',
                                style: TextStyle(fontSize: 14.0),
                              ),
                              const SizedBox(height: 12.0),
                              // TDEE multipliers table
                              const Text(
                                'To estimate Total Daily Energy Expenditure (TDEE), multiply BMR by an activity factor that matches your lifestyle:',
                                style: TextStyle(fontSize: 14.0),
                              ),
                              const SizedBox(height: 8.0),
                              Table(
                                border: TableBorder.all(color: Colors.white24),
                                columnWidths: {
                                  0: FlexColumnWidth(3),
                                  1: FlexColumnWidth(1),
                                },
                                children: const [
                                  TableRow(children: [
                                    Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Text('Activity Level', style: TextStyle(fontWeight: FontWeight.bold)),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Text('Multiplier', style: TextStyle(fontWeight: FontWeight.bold)),
                                    ),
                                  ]),
                                  TableRow(children: [
                                    Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Text('Sedentary (little or no exercise)'),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Text('1.2'),
                                    ),
                                  ]),
                                  TableRow(children: [
                                    Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Text('Lightly active (1–3 days/week)'),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Text('1.375'),
                                    ),
                                  ]),
                                  TableRow(children: [
                                    Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Text('Moderately active (3–5 days/week)'),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Text('1.55'),
                                    ),
                                  ]),
                                  TableRow(children: [
                                    Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Text('Very active (6–7 days/week)'),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Text('1.725'),
                                    ),
                                  ]),
                                  TableRow(children: [
                                    Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Text('Extra active (very intense daily exercise)'),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Text('1.9'),
                                    ),
                                  ]),
                                ],
                              ),
                              const SizedBox(height: 12.0),
                              const Text(
                                'Notes:\n• This is an estimate for guidance only; individual needs vary.\n• For more details and other formulas (Harris‑Benedict, Katch‑McArdle), see: calculator.net/bmr-calculator.html',
                                style: TextStyle(fontSize: 14.0),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 12.0),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

        ],
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: BottomButton(
        buttonTitle: 'RE-CALCULATE',
        onTap: () {
          Navigator.pop(context);
        },
      ),
    );
  }
}
