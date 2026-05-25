import 'package:boilerplate/data/services/auth_service.dart';
import 'package:boilerplate/presentation/home/temperature_provider.dart';
import 'package:boilerplate/utils/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TemperatureProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Konversi Suhu'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            onPressed: () async {
              await AuthService().signOut();
              Navigator.of(context).pushReplacementNamed(Routes.login);
            },
            icon: const Icon(Icons.logout),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Masukkan Suhu',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.thermostat),
              ),
            ),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              initialValue: provider.satuanInput,
              decoration: const InputDecoration(
                labelText: 'Satuan Input',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'Celsius',
                  child: Text('Celsius'),
                ),
                DropdownMenuItem(
                  value: 'Fahrenheit',
                  child: Text('Fahrenheit'),
                ),
                DropdownMenuItem(
                  value: 'Kelvin',
                  child: Text('Kelvin'),
                ),
                DropdownMenuItem(
                  value: 'Reamur',
                  child: Text('Reamur'),
                ),
              ],
              onChanged: (value) {
                provider.setSatuan(value ?? 'Celsius');
              },
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  provider.konversi(_controller.text);
                },
                child: const Text(
                  'Konversi',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: [
                  _resultCard('Celsius (°C)', provider.c),
                  _resultCard('Fahrenheit (°F)', provider.f),
                  _resultCard('Kelvin (K)', provider.k),
                  _resultCard('Reamur (°R)', provider.r),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _resultCard(String label, double value) {
    return Card(
      elevation: 4,
      child: ListTile(
        leading: const Icon(Icons.thermostat),
        title: Text(label),
        trailing: Text(
          value.toStringAsFixed(2),
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
