import 'dart:io';

void main() {
  stdout.writeln('=== Pilot Data Entry (Terminal Mode) ===');

  final pilotName = _ask('Enter Pilot Name');
  final flightNumber = _ask('Enter Flight Number');
  final aircraftType = _ask('Enter Aircraft Type');
  final licenseNumber = _ask('Enter Pilot License Number');
  final baseAirport = _ask('Enter Base Airport');
  final yearsOfExperience = _ask('Enter Years of Experience');

  stdout.writeln('\n=== Data Received ===');
  stdout.writeln('Pilot Name: $pilotName');
  stdout.writeln('Flight Number: $flightNumber');
  stdout.writeln('Aircraft Type: $aircraftType');
  stdout.writeln('License Number: $licenseNumber');
  stdout.writeln('Base Airport: $baseAirport');
  stdout.writeln('Experience: $yearsOfExperience years');
}

String _ask(String prompt) {
  while (true) {
    stdout.write('$prompt: ');
    final value = stdin.readLineSync()?.trim() ?? '';
    if (value.isNotEmpty) return value;
    stdout.writeln('Value cannot be empty. Please try again.');
  }
}
