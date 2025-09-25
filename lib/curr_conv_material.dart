import 'package:flutter/material.dart';

// StatelessWidget -> Cannot change its state once built. It is immutable.
//                   It only rebuilds if its parent widget rebuilds.

// StatefulWidget -> Can change its state over time using a State object.
//                  When the state changes, setState() is called to rebuild
//                  only this widget with the updated data.

// here We use a StatefulWidget because the output changes when the user interacts with the app.

// In Flutter (and programming in general), mutable state refers to data or variables that can change over time.

class CurrencyConverterMaterialPage extends StatefulWidget {
  const CurrencyConverterMaterialPage({super.key});

  // This connects our widget to its mutable state
  @override
  State<CurrencyConverterMaterialPage> createState() =>
      _CurrencyConverterMaterialPageState();
}

// This is the mutable state for the CurrencyConverterMaterialPage widget.
class _CurrencyConverterMaterialPageState
    extends State<CurrencyConverterMaterialPage> {
  // Variables
  double result = 0.00;
  final TextEditingController textEditingController = TextEditingController();
  // final variable's value cannot be changed once it has been assigned, although it can be assigned a value at runtime.
  // ✅ This line creates a TextEditingController, which is used to:
  // 👉 Control and access the text typed into a TextField.

  // Storing values of different currencies
  final Map<String, double> Currencyrates = {
    'U.S. Dollar (USD)': 85.50,
    'Euro (EUR)': 100.10,
    'British Pound (GBP)': 117.30,
    'Japanese Yen (JPY)': 0.591,
    'Australian Dollar (AUD)': 55.40,
    'Canadian Dollar (CAD)': 62.80,
    'Swiss Franc (CHF)': 106.15,
    'Chinese Yuan (CNH)': 12.00,
    'Hong Kong Dollar (HKD)': 10.95,
    'New Zealand Dollar (NZD)': 52.00,
  };

  String selectedCurrency = 'U.S. Dollar (USD)'; // default

  //  Currency Conversion logic
  void convert() {
    final input = textEditingController.text; //
    if (input.isEmpty) {
      return;
    }

    double rate = Currencyrates[selectedCurrency]!;
    // textEditingController.text
    // This gets the text that the user typed into a TextField.
    // double.parse(...) Converts the string "10" into a double value: 10.0.

    setState(
      () {
        result = double.parse(input) * rate;
      },
    ); //  tells the framework to rebuild the UI when your widget’s state (data) changes.
  }

  @override
  void dispose() {
    textEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderSide: const BorderSide(width: 2.0, style: BorderStyle.solid),
      borderRadius: BorderRadius.circular(5),
    );

    return Scaffold(
      //main background color
      backgroundColor: const Color(0xFF0D1B2A), // Dark navy blue
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 65, 130, 200),
        foregroundColor: Colors.white,
        elevation: 8,
        title: const Text(
          'Currency Converter',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Convert to INR',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'INR: ${result != 0 ? result.toStringAsFixed(3) : result.toStringAsFixed(0)}',
                style: const TextStyle(
                  color: Color(0xFFFFC107), // Yellow for INR
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              DropdownButton<String>(
                value:
                    selectedCurrency, // This is the currently selected item in the dropdown.
                dropdownColor: const Color(0xFF0D1B2A),
                style: const TextStyle(color: Color(0xFF2196F3), fontSize: 18),
                items: Currencyrates.keys.map((String currency) {
                  // We use a loop with .map(...) to create them automatically.
                  return DropdownMenuItem<String>(
                    value: currency,
                    child: Text(currency),
                  );
                }).toList(), // In Dart, .toList() is used to convert something that can be looped through (an Iterable) into an actual List.
                onChanged: (value) {
                  // value is a parameter variable — created by Flutter.
                  setState(() {
                    selectedCurrency =
                        value!; // ! is called the null assertion operator.
                    // “I promise this value is not null, so treat it like a non-null value.”
                    // selectedCurrency = value!; // ✅ Force Dart to treat value as non-null

                    // it is same as:
                    // if (value != null) {
                    //   setState(() {
                    //     selectedCurrency = value;
                    //   });
                    // }
                  });
                },
              ),
              const SizedBox(height: 10),
              TextField(
                controller: textEditingController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Enter amount in $selectedCurrency',
                  hintStyle: const TextStyle(color: Colors.white70),
                  prefixIcon: const Icon(
                    Icons.monetization_on_outlined,
                    color: Colors.white,
                  ),
                  filled: true,
                  fillColor: const Color(0xFF1B263B),
                  focusedBorder: border,
                  enabledBorder: border,
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: convert,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4CAF50), // Green
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                child: const Text('Convert'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
