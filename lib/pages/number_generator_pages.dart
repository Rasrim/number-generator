import 'package:material_ui/material_ui.dart';
import 'package:number_generator/widgets/my_button_widget.dart';
import 'package:number_generator/widgets/number_option_widget.dart';
import 'dart:math' as math;
class NumberGeneratorPage extends StatefulWidget {
  const NumberGeneratorPage({super.key});

  @override
  State<NumberGeneratorPage> createState() => _NumberGeneratorPageState();
}

class _NumberGeneratorPageState extends State<NumberGeneratorPage> {

final math.Random random = math.Random();

  int firstNumber=0;
  int secondNumber=0;
  int attempts=0;
  bool gameFinished=false;
  String? finalResult;

  int correct=0;
  int incorrect=0;

  int? selectedIndex;
  String result="Select one side!!!";

  bool? isCorrect;

  final _gap=const SizedBox(height:15);

  @override
  void initState(){
    super.initState();
    generateNumbers();
  }

  void generateNumbers(){
    firstNumber= random.nextInt(100)+1;
    secondNumber= random.nextInt(100)+1;

    while(firstNumber==secondNumber){
      secondNumber=random.nextInt(100)+1;
    }
  }

  void checkNumber(int index){
    if(selectedIndex!=null || gameFinished){
      return;
    }
    
    setState(() {
      selectedIndex=index;
      int selectedNumber=
      index==0?firstNumber:secondNumber;
      int otherNumber=
       index==0? secondNumber:firstNumber;
       attempts++;
      
      if(selectedNumber>otherNumber){
        correct++;
        isCorrect=true;
        result= "You Won!!!";
      }else{ 
        incorrect++;
        isCorrect=false;
        result="You Lose!!!";
      }
      if(attempts==10){
      gameFinished=true;
      if(correct>incorrect){
        finalResult="Congratulations! You are the Winner!!!";
      }
      else if(incorrect>correct){
        finalResult="Sorry! You are the Loser!!!";
      }
      else{
        finalResult="It's a Draw!!!";
      }
    }
    }
    );
  }

  void nextRound(){
    if(gameFinished) return;
    setState(() {
      generateNumbers();
      selectedIndex=null;
      isCorrect=null;
      result="Select one side!!!";
    });
  }

  void restartGame(){
    setState(() {
      correct=0;
      incorrect=0;

      attempts=0;
      gameFinished=false;
      finalResult=null;

      selectedIndex=null;
      isCorrect=null;

      generateNumbers();

      result="Select one side!!!";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Number Generator"),
        centerTitle: true,
      ),
      body: Padding(padding: .all(20),
      child: Column(
        children: [
          const SizedBox(height: 35),
          const Text("Choose the greater number",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
          ),
          const SizedBox(height: 35),
          Row(children: [
            Expanded(child: NumberOption(
              number: selectedIndex==null ? "?" 
              :firstNumber.toString(),
              title: "Left",
              onTap: selectedIndex==null  && !gameFinished
              ?()=> checkNumber(0)
              :null,
            ),
            ),

            const SizedBox(height: 20),
            Text(
              "Attempts: $attempts/10",
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            Expanded(
              child: NumberOption(
              number: selectedIndex==null
              ? "?"
              : secondNumber.toString(),

              title: "Right",
              onTap: selectedIndex== null && !gameFinished
              ?() => checkNumber(1)
              :null,
            ),
            ),
          ],
          ),

          const SizedBox(height: 35),

          Row(
            mainAxisAlignment: .spaceEvenly,
          children: [

            Text(
              "Correct: $correct",
              style: const TextStyle(
                fontSize: 17,
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(
              "Incorrect: $incorrect",
              style: const TextStyle(
                fontSize: 17,
                color: Colors.red,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
          ),
          const SizedBox(height: 35),

          Text(
            result,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: isCorrect==null 
              ? Colors.black
              :isCorrect! 
              ? Colors.green
              :Colors.red,
            ),
          ),
          if(gameFinished)
          Text(finalResult!,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
          ),
          
          const Spacer(),
          MyButtonWidget(
            text:"Next Round",
            onPressed: selectedIndex!=null&& !gameFinished
            ? nextRound
            :null,
          ),
          _gap,

          MyButtonWidget(
            text: "Restart Game",
            onPressed: restartGame,
            outlined: true,
            ),

          const SizedBox(height: 15),
        ],
      ),
      ),
    );
  }
}

