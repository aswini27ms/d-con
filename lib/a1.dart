import 'dart:io';

class DisasterPriority {
  static Map<String, int> disasterWeights = {
    'Avalanche': 10,
    'Cold wave': 8,
    'Cyclone': 9,
    'Earthquake': 10,
    'Floods': 9,
    'Gas or Chemical leakage': 7,
    'Heat wave': 8,
    'Landslide': 9,
    'Forest fire': 8,
    'Nuclear Radiological Emergencies': 10,
    'Tsunami': 9
  };

  static int calculatePriority(String disasterType, DateTime timeReceived) {
    int basePriority = disasterWeights[disasterType] ?? 0;

    // Calculate time difference from current time to time received
    Duration timeDifference = DateTime.now().difference(timeReceived);
    int hoursSinceReceived = timeDifference.inHours;

    // Adjust priority based on time elapsed
    int timeAdjustment = (24 - hoursSinceReceived) ~/ 4; // Decrease priority by 1 every 4 hours
    int adjustedPriority = basePriority - timeAdjustment;

    return adjustedPriority > 0 ? adjustedPriority : 0; // Ensure priority is non-negative
  }

  static String getHighestPriority(List<Map<String, dynamic>> inputs) {
    int highestPriority = -1;
    String highestPriorityDisaster = '';

    for (var input in inputs) {
      String disasterType = input['disasterType'];
      DateTime timeReceived = input['timeReceived'];

      int priority = calculatePriority(disasterType, timeReceived);

      if (priority > highestPriority) {
        highestPriority = priority;
        highestPriorityDisaster = disasterType;
      }
    }

    return highestPriorityDisaster;
  }
}

void main() {
  List<Map<String, dynamic>> inputs = [];

  // Get input from the user
  for (int i = 0; i < 3; i++) {
    stdout.write('Enter disaster type: ');
    String disasterType = stdin.readLineSync() ?? '';
    
    stdout.write('Enter time received (YYYY-MM-DD HH:MM format): ');
    String timeString = stdin.readLineSync() ?? '';
    DateTime timeReceived = DateTime.parse(timeString);

    inputs.add({'disasterType': disasterType, 'timeReceived': timeReceived});
  }

  String highestPriorityDisaster = DisasterPriority.getHighestPriority(inputs);
  // ignore: avoid_print
  print('Highest priority disaster type: $highestPriorityDisaster');
}