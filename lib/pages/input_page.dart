import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:bmi/components/custom_card.dart';
import 'package:bmi/components/icon_card.dart';
import 'package:bmi/constants.dart';
import 'result_page.dart';
import 'package:bmi/components/bottom_button.dart';
import 'package:bmi/components/round_icon_button.dart';
import 'package:bmi/calculator.dart';

class InputPage extends StatefulWidget {
  const InputPage({Key? key}) : super(key: key);

  @override
  State<InputPage> createState() => _InputPageState();
}

// Input page: collect gender, height, weight, age; validate then compute BMR
class _InputPageState extends State<InputPage> {
  Gender? selectedGender;
  int height = 160;
  int weight = 60;
  int age = 25;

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
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
            child: Text(
              'Enter your details below to calculate your estimated BMR',
              style: TextStyle(fontSize: 13.0, color: Colors.white70),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: Row(
              children: [
                      Expanded(
                        child: CustomCard(
                          color: selectedGender == Gender.male
                              ? const Color.fromARGB(255, 33, 40, 177)
                              : inactiveCardColor,
                          cardChild: IconCard(
                            cardIcon: FontAwesomeIcons.mars,
                            caption: 'MALE',
                          ),
                          onPress: () {
                            setState(() {
                              selectedGender = Gender.male;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: CustomCard(
                          color: selectedGender == Gender.female
                              ? const Color.fromARGB(255, 33, 40, 177)
                              : inactiveCardColor,
                          cardChild: IconCard(
                            cardIcon: FontAwesomeIcons.venus,
                            caption: 'FEMALE',
                          ),
                          onPress: () {
                            setState(() {
                              selectedGender = Gender.female;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Text(
                    selectedGender == null
                        ? 'Please select your gender (required for accurate BMR)'
                        : 'Selected: ${selectedGender == Gender.male ? 'Male' : 'Female'}',
                    style: const TextStyle(fontSize: 14.0, color: Colors.white70),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: CustomCard(
              color: activeCardColor,
              cardChild: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'HEIGHT',
                    style: labelTextStyle,
                  ),
                  const SizedBox(height: 6.0),
                  const Text(
                    'Set your height in centimeters (cm)',
                    style: TextStyle(fontSize: 12.0, color: Color(0xFFB0B3C6)),
                  ),
                  const SizedBox(height: 6.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        height.toString(),
                        style: numberTextStyle,
                      ),
                      const Text(
                        ' cm',
                        style: labelTextStyle,
                      ),
                    ],
                  ),
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: Colors.white,
                      inactiveTrackColor: const Color(0xFF8D8E98),
                      thumbColor: const Color.fromARGB(255, 21, 164, 235),
                      overlayColor: const Color(0x29EB1555),
                      thumbShape:
                          const RoundSliderThumbShape(enabledThumbRadius: 15.0),
                      overlayShape:
                          const RoundSliderOverlayShape(overlayRadius: 30.0),
                    ),
                    child: Slider(
                      value: height.toDouble(),
                      min: 120.0,
                      max: 220.0,
                      onChanged: (double value) {
                        setState(() {
                          height = value.round();
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: CustomCard(
                    color: activeCardColor,
                    cardChild: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'WEIGHT',
                          style: labelTextStyle,
                        ),
                        const SizedBox(height: 6.0),
                        const Text(
                          'Your body weight in kilograms (kg)',
                          style: TextStyle(fontSize: 12.0, color: Color(0xFFB0B3C6)),
                        ),
                        const SizedBox(height: 6.0),
                        Text(
                          weight.toString(),
                          style: numberTextStyle,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            RoundIconButton(
                              icon: FontAwesomeIcons.minus,
                              onPressed: () {
                                setState(() {
                                  if (weight >= 30) {
                                    weight--;
                                  }
                                });
                              },
                            ),
                            const SizedBox(
                              width: 10.0,
                            ),
                            RoundIconButton(
                              icon: FontAwesomeIcons.plus,
                              onPressed: () {
                                setState(() {
                                  weight++;
                                });
                              },
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: CustomCard(
                    color: activeCardColor,
                    cardChild: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'AGE',
                          style: labelTextStyle,
                        ),
                        const SizedBox(height: 6.0),
                        const Text(
                          'Your age in years (used in the BMR formula)',
                          style: TextStyle(fontSize: 12.0, color: Color(0xFFB0B3C6)),
                        ),
                        const SizedBox(height: 6.0),
                        Text(
                          age.toString(),
                          style: numberTextStyle,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            RoundIconButton(
                              icon: FontAwesomeIcons.minus,
                              onPressed: () {
                                setState(() {
                                  if (age > 10) {
                                    age--;
                                  }
                                });
                              },
                            ),
                            const SizedBox(
                              width: 10.0,
                            ),
                            RoundIconButton(
                              icon: FontAwesomeIcons.plus,
                              onPressed: () {
                                setState(() {
                                  age++;
                                });
                              },
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Validate inputs, compute BMR, then navigate to ResultPage.

        ],
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: BottomButton(
        buttonTitle: 'CALCULATE',
        onTap: () {
          if (selectedGender == null) {
            showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: const Text('Gender required'),
                    content: const Text('Please select your gender to get an accurate BMR result.'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('OK'),
                      )
                    ],
                  );
                });
            return;
          }

          Calculator cal = Calculator(
              height: height, weight: weight, gender: selectedGender!, age: age);
          String bmr = cal.calculateBMR();
          String result = cal.getResult();
          String information = cal.getInterpretation();
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ResultPage(
                result: result,
                bmr: bmr,
                information: information,
              ),
            ),
          );
        },
      ),
    );
  }
}
