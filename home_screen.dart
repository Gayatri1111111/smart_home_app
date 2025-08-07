import 'package:flutter/material.dart';
import 'appliance_model.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Appliance> appliances = [
    Appliance(name: 'Fan', isOn: false, type: ApplianceType.Fan),
    Appliance(name: 'AC', isOn: false, type: ApplianceType.AC),
    Appliance(name: 'TV', isOn: false, type: ApplianceType.TV),
    Appliance(name: 'Ceiling Light', isOn: false, type: ApplianceType.Light),
  ];

  void pickColor(Appliance appliance) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Pick a color"),
        content: SingleChildScrollView(
          child: ColorPicker(
            pickerColor: appliance.color,
            onColorChanged: (color) => setState(() => appliance.color = color),
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text("Done")),
        ],
      ),
    );
  }

  Widget buildControl(Appliance appliance) {
    switch (appliance.type) {
      case ApplianceType.Fan:
        return Slider(
          value: appliance.speed,
          min: 0,
          max: 5,
          divisions: 5,
          label: 'Speed: \${appliance.speed.round()}',
          onChanged: appliance.isOn
              ? (val) => setState(() => appliance.speed = val)
              : null,
        );
      case ApplianceType.AC:
        return Slider(
          value: appliance.temperature,
          min: 16,
          max: 30,
          divisions: 14,
          label: '\${appliance.temperature.round()}°C',
          onChanged: appliance.isOn
              ? (val) => setState(() => appliance.temperature = val)
              : null,
        );
      case ApplianceType.Light:
        return Column(
          children: [
            Slider(
              value: appliance.brightness,
              min: 0,
              max: 1,
              divisions: 10,
              label: 'Brightness: \${(appliance.brightness * 100).round()}%',
              onChanged: appliance.isOn
                  ? (val) => setState(() => appliance.brightness = val)
                  : null,
            ),
            TextButton(
              onPressed: appliance.isOn ? () => pickColor(appliance) : null,
              child: const Text("Change Color"),
            ),
          ],
        );
      default:
        return const SizedBox.shrink();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Smart Home Controller")),
      body: ListView.builder(
        itemCount: appliances.length,
        itemBuilder: (context, index) {
          final appliance = appliances[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              title: Text(appliance.name),
              subtitle: buildControl(appliance),
              trailing: Switch(
                value: appliance.isOn,
                onChanged: (val) {
                  setState(() {
                    appliance.isOn = val;
                  });
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
