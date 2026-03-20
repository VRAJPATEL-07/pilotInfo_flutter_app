import 'package:flutter/material.dart';

void main() {
  runApp(const AviationDataPassApp());
}

class AviationDataPassApp extends StatelessWidget {
  const AviationDataPassApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pilot Data Transfer',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const ScreenA(),
    );
  }
}

class PilotData {
  final String pilotName;
  final String flightNumber;
  final String aircraftType;
  final String licenseNumber;
  final String baseAirport;
  final String yearsOfExperience;

  const PilotData({
    required this.pilotName,
    required this.flightNumber,
    required this.aircraftType,
    required this.licenseNumber,
    required this.baseAirport,
    required this.yearsOfExperience,
  });
}

class ScreenA extends StatefulWidget {
  const ScreenA({super.key});

  @override
  State<ScreenA> createState() => _ScreenAState();
}

class _ScreenAState extends State<ScreenA> {
  final _formKey = GlobalKey<FormState>();
  final _pilotNameController = TextEditingController();
  final _flightNoController = TextEditingController();
  final _aircraftController = TextEditingController();
  final _licenseController = TextEditingController();
  final _baseAirportController = TextEditingController();
  final _experienceController = TextEditingController();

  @override
  void dispose() {
    _pilotNameController.dispose();
    _flightNoController.dispose();
    _aircraftController.dispose();
    _licenseController.dispose();
    _baseAirportController.dispose();
    _experienceController.dispose();
    super.dispose();
  }

  void _goToScreenB() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields before continuing.')),
      );
      return;
    }

    final data = PilotData(
      pilotName: _pilotNameController.text.trim(),
      flightNumber: _flightNoController.text.trim(),
      aircraftType: _aircraftController.text.trim(),
      licenseNumber: _licenseController.text.trim(),
      baseAirport: _baseAirportController.text.trim(),
      yearsOfExperience: _experienceController.text.trim(),
    );

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ScreenB(data: data)),
    );
  }

  String? _requiredValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Screen A - Enter Pilot Data')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextFormField(
                        controller: _pilotNameController,
                        decoration: const InputDecoration(
                          labelText: 'Pilot Name',
                          border: OutlineInputBorder(),
                        ),
                        validator: _requiredValidator,
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _flightNoController,
                        decoration: const InputDecoration(
                          labelText: 'Flight Number',
                          border: OutlineInputBorder(),
                        ),
                        validator: _requiredValidator,
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _aircraftController,
                        decoration: const InputDecoration(
                          labelText: 'Aircraft Type',
                          border: OutlineInputBorder(),
                        ),
                        validator: _requiredValidator,
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _licenseController,
                        decoration: const InputDecoration(
                          labelText: 'Pilot License Number',
                          border: OutlineInputBorder(),
                        ),
                        validator: _requiredValidator,
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _baseAirportController,
                        decoration: const InputDecoration(
                          labelText: 'Base Airport',
                          border: OutlineInputBorder(),
                        ),
                        validator: _requiredValidator,
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _experienceController,
                        decoration: const InputDecoration(
                          labelText: 'Years of Experience',
                          border: OutlineInputBorder(),
                        ),
                        validator: _requiredValidator,
                      ),
                      const SizedBox(height: 18),
                      ElevatedButton(
                        onPressed: _goToScreenB,
                        child: const Text('Show My Data Entry'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ScreenB extends StatelessWidget {
  final PilotData data;

  const ScreenB({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Screen B - Received Data')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Pilot Information', style: textTheme.titleLarge),
                    const SizedBox(height: 12),
                    Text('Pilot Name: ${data.pilotName}'),
                    const SizedBox(height: 8),
                    Text('Flight Number: ${data.flightNumber}'),
                    const SizedBox(height: 8),
                    Text('Aircraft Type: ${data.aircraftType}'),
                    const SizedBox(height: 8),
                    Text('License Number: ${data.licenseNumber}'),
                    const SizedBox(height: 8),
                    Text('Base Airport: ${data.baseAirport}'),
                    const SizedBox(height: 8),
                    Text('Experience: ${data.yearsOfExperience} years'),
                    const SizedBox(height: 18),
                    Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Edit The Information'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
