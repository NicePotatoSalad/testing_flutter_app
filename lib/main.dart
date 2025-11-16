import 'package:english_words/english_words.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MyAppState(),
      child: MaterialApp(
        title: 'Namer App',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 54, 53, 54)),
        ),
        home: MyHomePage(),
      ),
    );
  }
}

class MyAppState extends ChangeNotifier {
  // data fields and variables
  // change notifier to notify listeners when data changes
  var current = WordPair.random(); // declaring is needed to show initial value
  var wordsHistory = [];

  void getNext() {
    wordsHistory.add(current);
    current = WordPair.random();
    notifyListeners();
  }

  void getPrevious() {
    if (wordsHistory.isNotEmpty) {
      current = wordsHistory[wordsHistory.length - 1];
      wordsHistory.removeLast();
      notifyListeners();
    } else {
      print("No previous word pairs available.");
    }
  } 
}

class MyHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var appState = context.watch<MyAppState>();
    var pair = appState.current;

    return Scaffold(
      body: Column(
        children: [
          MainTitleText(),

          BigCard(pair: pair),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              PreviousButton(appState: appState),
              const SizedBox(width: 10),
              NextButton(appState: appState),
            ],
          ),
        ],
      ),
    );
  }
}

class NextButton extends StatelessWidget {
  const NextButton({
    super.key,
    required this.appState,
  });

  final MyAppState appState;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    final buttonStyle = ButtonStyle(
      // size
      minimumSize: WidgetStateProperty.all<Size>(
        const Size(150, 50),
      ),
      // border
      shape: WidgetStateProperty.all<RoundedRectangleBorder>(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18.0),
          side: BorderSide(
            color: theme.colorScheme.primary,
            width: 2.0,
          ),
        ),
      ),
    );

    final textStyle = TextStyle(
      fontSize: 20
    );

    return Padding(
      padding: const EdgeInsets.only(
        top: 20,
        bottom: 20,
        right: 10,
        left: 10
      ),
      child: ElevatedButton(
        style: buttonStyle,
        onPressed: () {
          appState.getNext();
        },
        child: Text(
          'Next',
          style: textStyle,
        ),
      ),
    );
  }
}

class MainTitleText extends StatelessWidget {
  const MainTitleText({
    super.key,
  });
  
  final style = const TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 30,
        bottom: 30,
        right: 10,
        left: 10,
      ),
      child: Center(
        child: Text(
          'Awesome Idea:',
          style: style, 
        ),
      ),
    );
  }
}

class BigCard extends StatelessWidget {
  const BigCard({
    super.key,
    required this.pair,
  });

  final WordPair pair;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final style = theme.textTheme.displayMedium!.copyWith(
      color: theme.colorScheme.onPrimary,
      fontFamily: 'RobotoSlab',
      letterSpacing: 2.0
    );

    return Card(
      color: theme.colorScheme.primary,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Text(pair.asPascalCase, style: style),
      ),
    );
  }
}

class PreviousButton extends StatelessWidget {
  const PreviousButton({
    super.key,
    required this.appState,
  });

  final MyAppState appState;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    final buttonStyle = ButtonStyle(
      // size
      minimumSize: WidgetStateProperty.all<Size>(
        const Size(150, 50),
      ),
      // border
      shape: WidgetStateProperty.all<RoundedRectangleBorder>(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18.0),
          side: BorderSide(
            color: theme.colorScheme.primary,
            width: 2.0,
          ),
        ),
      ),
    );

    final textStyle = TextStyle(
      fontSize: 20
    );

    return Padding(
      padding: const EdgeInsets.only(
        top: 20,
        bottom: 20,
        right: 10,
        left: 10
      ),
      child: ElevatedButton(
        style: buttonStyle,
        onPressed: () {
          appState.getPrevious();
        },
        child: Text(
          'Previous',
          style: textStyle,
        ),
      ),
    );
  }
}