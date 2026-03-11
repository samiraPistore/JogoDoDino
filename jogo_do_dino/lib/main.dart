import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Dino',
      theme: ThemeData(
        primarySwatch: Colors.blue,
<<<<<<< HEAD
        visualDensity: VisualDensity.adaptivePlatformDensity
      ),
      home: MyHomePage(title: 'Flutter Dino Home Page'),
    );

  }
}

class MyHomePage extens StatefulWidget{
  MyHomePage({super.key, this.title});
  
  final String title;

  @override
  _MyHomePageState createState() => _MyHomePageState();

}

class _MyHomePageState extends State<MyHomePage>{
  Dino dino = Dino();
  double runDistance = 0;
  
  @override
  void initState(){
    super.initState();
  }

  @override
  Widget build(BuildContext context){
    Size screenSize = MediaQuery.of(context).size;
    Rect dinoRect = dino.getRect(screenSize, runDistance);
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            left: dinoRect.left,
            top: dinoRect.top,
            width: dinoRect.width,
            height: dinoRect.height,
            child: dino.render(),
          )
        ],
      ),
    );
  }
}

=======
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: MyHomePage(title: 'Flutter Dino Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, this.title});

  final String? title;

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> with TickerProviderStateMixin {
  late AnimationController worldController;
  Dino dino = Dino();
  double runDistance = 0;
  Duration? lastUpdateCall;

  @override
  void initState() {
    super.initState();

    worldController =
        AnimationController(vsync: this, duration: Duration(days: 99));
    worldController.addListener(_update);
    worldController.forward();
  }

  _update() {
    dino.update(lastUpdateCall, worldController.lastElapsedDuration);

    lastUpdateCall = worldController.lastElapsedDuration;
  }

  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.of(context).size;
    Rect dinoRect = dino.getRect(screenSize, runDistance);

    return Scaffold(
        appBar: AppBar(
          title: Text(widget.title ?? ''),
        ),
        body: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () {
              dino.jump();
            },
            child: Stack(alignment: Alignment.center, children: [
              AnimatedBuilder(
                  animation: worldController,
                  builder: (context, _) {
                    Rect dinoRect = dino.getRect(screenSize, runDistance);
                    return Positioned(
                      left: dinoRect.left,
                      top: dinoRect.top,
                      width: dinoRect.width,
                      height: dinoRect.height,
                      child: dino.render(),
                    );
                  }),
            ])));
  }
}
>>>>>>> master
