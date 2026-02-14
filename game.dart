import 'dart:io';
void main() {
  print("== Welcome to Game ==");

  print("Enter Number Players:");
  int counter = int.parse(stdin.readLineSync()!);
  List <String> players=[];

  for (int i = 1; i <= counter; i++) {
    print("Enter player ($i) name:");
    String? playerName = stdin.readLineSync();
     players.add(playerName ?? 'Player $i');
    
    print("Welcome ${players[i-1]} 🎮");
  }
  
   print("--- Registered Players ---");
  for (int i = 0; i < players.length; i++) {
    print("${i + 1}. ${players[i]}");
  }
  bool run=true;
  while (run) {
    print("Start Y/N");

  String?  Start = stdin.readLineSync();
  Start  =Start ?.trim().toUpperCase();

    if (Start =="Y") {
    print('\n--- Menu ---');
    print('A.Level(1)\nB.Level(2)\nC.Level(3)\nD.Exit\nChoose an option:');
    String? choice = stdin.readLineSync();
    choice = choice?.trim().toUpperCase();
    switch(choice){
       case 'A':
        print('🎮 Starting Level 1...');
        // Add Level 1 logic here
        break;
        
      case 'B':
        print('🎮 Starting Level 2...');
        // Add Level 2 logic here
        break;
        
      case 'C':
        print('🎮 Starting Level 3...');
        // Add Level 3 logic here
        break;
        
      case 'D':
        run=false;
        print('👋 Exiting game. Goodbye!');
        break;

      default:
        print('❌ Invalid option! Please choose A, B, C, or D');
    }
    }
     else if (Start == "N") {
     run=false;
    print('\n👋 Game cancelled. Goodbye!');
  } else {
    print('\n❌ Invalid input! Please enter Y or N');
  }
}
  }
  