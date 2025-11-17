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
  var wordsHistory = <WordPair>[];
  var favorites = <WordPair>[];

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

  void toggleFavorite() {
    if (favorites.contains(current)) {
      favorites.remove(current);
    } else {
      favorites.add(current);
    }
    notifyListeners();
  }
}

// ...

class MyHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          SafeArea(
            child: NavigationRail(
              extended: false,
              destinations: [
                NavigationRailDestination(
                  icon: Icon(Icons.home),
                  label: Text('Home'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.favorite),
                  label: Text('Favorites'),
                ),
              ],
              selectedIndex: 0,
              onDestinationSelected: (value) {
                print('selected: $value');
              },
            ),
          ),
          Expanded(
            child: Container(
              color: Theme.of(context).colorScheme.primaryContainer,
              child: GeneratorPage(),
            ),
          ),
        ],
      ),
    );
  }
}

class GeneratorPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var appState = context.watch<MyAppState>();
    var pair = appState.current;

    IconData icon;
    if (appState.favorites.contains(pair)) {
      icon = Icons.favorite;
    } else {
      icon = Icons.favorite_border;
    }

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          BigCard(pair: pair),
          SizedBox(height: 10),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton.icon(
                onPressed: () {
                  appState.toggleFavorite();
                },
                icon: Icon(icon),
                label: Text('Like'),
              ),
              SizedBox(width: 10),
              ElevatedButton(
                onPressed: () {
                  appState.getNext();
                },
                child: Text('Next'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ...

class LikeButton extends StatelessWidget {
  const LikeButton({
    super.key,
    required this.appState,
    required this.icon,
  });

  final MyAppState appState;
  
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final buttonStyle = ButtonStyle(
      // size
      minimumSize: WidgetStateProperty.all<Size>(
        const Size(340, 50),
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
        top: 10,
        bottom: 20,
        right: 10,
        left: 10
      ),
      child: ElevatedButton.icon(
        style: buttonStyle,
        onPressed: () {
          appState.toggleFavorite();
        },
        icon: Icon(icon),
        label: Text(
          'Like',
          style: textStyle,
          ),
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