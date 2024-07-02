import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:project_3_utip/widgets/bill_amount_field.dart';
import 'package:project_3_utip/widgets/person_counter.dart';
import 'package:project_3_utip/widgets/tip_row.dart';
import 'package:project_3_utip/widgets/tip_slider.dart';
import 'package:project_3_utip/widgets/total_amount.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'uTip',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const UTip(),
    );
  }
}

class UTip extends StatefulWidget {
  const UTip({super.key});

  @override
  State<UTip> createState() => _UTipState();
}

class _UTipState extends State<UTip> {
  int _personCount = 1;

  double _tipPercentage = 0.0;
  double _billTotal = 0;

  double totalPerPerson() {
    return ((_billTotal * _tipPercentage) + (_billTotal)) / _personCount;
  }

  double totalTipAmount() {
    return (_billTotal * _tipPercentage);
  }

  void increment() {
    setState(() {
      _personCount++;
    });
  }

  void decrement() {
    setState(() {
      if (_personCount > 1) {
        _personCount--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    double total = totalPerPerson();
    double totalTip = totalTipAmount();

    final style = theme.textTheme.titleMedium!.copyWith(
        color: theme.colorScheme.onPrimary, fontWeight: FontWeight.bold);
    return Scaffold(
      appBar: AppBar(
        title: const Text('uTip App'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TotalPerPerson(theme: theme, style: style, total: total),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                  border:
                      Border.all(color: theme.colorScheme.primary, width: 2),
                  borderRadius: BorderRadius.circular(5)),
              child: Column(
                children: [
                  BillAmountField(
                    onChanged: (value) {
                      setState(() {
                        _billTotal = double.parse(value);
                      });
                    },
                    billAmount: _billTotal.toString(),
                  ),
                  PersonCounter(
                    theme: theme,
                    personCount: _personCount,
                    onDecrement: decrement,
                    onIncrement: increment,
                  ),
                  TipRow(theme: theme, totalTip: totalTip),
                  Text('${(_tipPercentage * 100).round()}%'),
                  TipSlider(
                    tipPercentage: _tipPercentage,
                    onChanged: (double value) {
                      setState(() {
                        _tipPercentage = value;
                      });
                    },
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
