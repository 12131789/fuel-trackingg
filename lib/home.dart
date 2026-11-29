
import 'package:flutter/material.dart';
import 'addfuel.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Fuel fuel = Fuel();
  String totalPrice = '0.00';

  void updateFuelType(int type) {
    setState(() {
      fuel.type = type;
      totalPrice = fuel.getTotalPrice();
    });
  }

  void updateLiters(String value) {
    setState(() {
      fuel.liters = double.tryParse(value) ?? 0;
      totalPrice = fuel.getTotalPrice();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // Background Color
      backgroundColor: Colors.grey[100],

      // AppBar Design
      appBar: AppBar(
        title: const Text('Add Fuel'),
        centerTitle: true,
        backgroundColor: Colors.blue[900],
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Fuel Type and Quantity Design
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.local_gas_station,
                          color: Colors.blue,
                        ),
                        SizedBox(width: 10),
                        Text(
                          'Fuel Type',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    FuelTypeWidget(
                      fuel: fuel,
                      updateFuelType: updateFuelType,
                    ),

                    const SizedBox(height: 20),

                    const Row(
                      children: [
                        Icon(
                          Icons.water_drop,
                          color: Colors.blue,
                        ),
                        SizedBox(width: 10),
                        Text(
                          'Fuel Quantity (Liters)',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    TextField(
                      keyboardType:
                      const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Enter liters',
                        suffixText: 'L',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onChanged: (value) {
                        updateLiters(value);
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Price per Liter Design
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.blue[100],
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.sell, color: Colors.blue),
                        SizedBox(width: 10),
                        Text(
                          'Price per Liter',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Fuel 95',
                          style: TextStyle(fontSize: 18),
                        ),
                        Text(
                          '\$${fuel.price95.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Fuel 98',
                          style: TextStyle(fontSize: 18),
                        ),
                        Text(
                          '\$${fuel.price98.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      'Fixed prices',
                      style: TextStyle(
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Total Price Design
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.green[100],
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.calculate,
                          color: Colors.green,
                        ),
                        SizedBox(width: 10),
                        Text(
                          'Total Price',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    Text(
                      '\$$totalPrice',
                      style: const TextStyle(
                        fontSize: 35,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),

                    const SizedBox(height: 5),

                    const Text(
                      'Automatically calculated',
                      style: TextStyle(
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
