import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Animal Sound',
      theme: ThemeData(colorSchemeSeed: Colors.blue),
      home: const AnimalSounds(),
    );
  }
}

class AnimalSounds extends StatelessWidget {
  const AnimalSounds({super.key});

  //동물 울움소리 재생을 위한 사운드
  void playSound(String name) {
    final player = AudioPlayer();
    player.play(AssetSource('$name.wav'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Animal Sounds'),
        centerTitle: true,
        leading: SizedBox(
          height: 50,
          width: 150,
          child: Lottie.asset("lib/lottie/cat.json"),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        playSound('bear');
                      },
                      child: Image.asset("images/bear.png", height: 100),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 10, bottom: 10),
                      child: Container(
                        width: 115,
                        height: 2,
                        color: Colors.green,
                      ),
                    ),
                    const Text("Bear", style: TextStyle(fontSize: 20)),
                  ],
                ), //1번 컬럼의 끝
                //
                Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        playSound('fox');
                      },
                      child: Image.asset("images/fox.png", height: 100),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 10, bottom: 10),
                      child: Container(
                        width: 115,
                        height: 2,
                        color: Colors.green,
                      ),
                    ),
                    const Text("Fox", style: TextStyle(fontSize: 20)),
                  ],
                ), //2번 컬럼의 끝
                //
              ],
            ),
          ), //첫번째 row widgz

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        playSound('camel');
                      },
                      child: Image.asset("images/camel.png", height: 100),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 10, bottom: 10),
                      child: Container(
                        width: 115,
                        height: 2,
                        color: Colors.green,
                      ),
                    ),
                    const Text("Camel", style: TextStyle(fontSize: 20)),
                  ],
                ), //1번 컬럼의 끝
                //),
                Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        playSound('koala');
                      },
                      child: Image.asset("images/koala.png", height: 100),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 10, bottom: 10),
                      child: Container(
                        width: 115,
                        height: 2,
                        color: Colors.green,
                      ),
                    ),
                    const Text("Koloa", style: TextStyle(fontSize: 20)),
                  ],
                ), //1번 컬럼의 끝
                //),
              ],
            ),
          ), //듀번째 row widgz

          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        playSound('lion');
                      },
                      child: Image.asset("images/lion.png", height: 100),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 10, bottom: 10),
                      child: Container(
                        width: 115,
                        height: 2,
                        color: Colors.green,
                      ),
                    ),
                    const Text("Lion", style: TextStyle(fontSize: 20)),
                  ],
                ), //1번 컬럼의 끝
                //),
                Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        playSound('tiger');
                      },
                      child: Image.asset("images/tiger.png", height: 100),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 10, bottom: 10),
                      child: Container(
                        width: 115,
                        height: 2,
                        color: Colors.green,
                      ),
                    ),
                    const Text("Tiger", style: TextStyle(fontSize: 20)),
                  ],
                ), //1번 컬럼의 끝
                //),
              ],
            ),
          ), //세번째 row widgz
        ], //가장 외곽의 children
      ),
    );
  }
}
