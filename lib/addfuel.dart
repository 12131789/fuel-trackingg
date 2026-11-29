
import 'package:flutter/material.dart';

class Fuel {
  int type = 95;
  double liters = 0;

  final double price95 = 1.21;
  final double price98 = 1.22;

  String getTotalPrice() {
    if (type == 95) {
      return (liters * price95).toStringAsFixed(2);
    }
    return (liters * price98).toStringAsFixed(2);
  }
}

class FuelTypeWidget extends StatefulWidget {
  const FuelTypeWidget({
    required this.fuel,
    required this.updateFuelType,
    super.key,
  });

  final Fuel fuel;
  final Function(int) updateFuelType;

  @override
  State<FuelTypeWidget> createState() =>
      FuelTypeWidgetState();
}

class FuelTypeWidgetState extends State<FuelTypeWidget> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Radio<int>(
          value: 95,
          groupValue: widget.fuel.type,
          onChanged: (value) {
            setState(() {
              widget.updateFuelType(value as int);
            });
          },
        ),
        const Text(
          '95',
          style: TextStyle(fontSize: 18),
        ),
        const SizedBox(width: 25),
        Radio<int>(
          value: 98,
          groupValue: widget.fuel.type,
          onChanged: (value) {
            setState(() {
              widget.updateFuelType(value as int);
            });
          },
        ),
        const Text(
          '98',
          style: TextStyle(fontSize: 18),
        ),
      ],
    );
  }
}
