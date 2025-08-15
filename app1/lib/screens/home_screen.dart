import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  int _counter=0;

  void _incrementCounter(){
    _counter++;
    setState(() {});
  }

  void _restCounter(){
    _counter=0;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: const Text('Sayaç   Uygulaması'),
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: const Color.fromARGB(255, 170, 245, 177),
          fontFamily: 'Bungee',
          fontSize: 24
          ),
      ),
        backgroundColor: Color.fromARGB(255, 255, 255, 255),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Stack(children: [
                Image.asset('assets/images/board.jpg'),
                Positioned(
                  top: 106,
                  right: 72,
                  child: _counterText(),
                ),
              ],),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children:[
                    Image.asset('assets/images/rest.png',width: 150),
                    Positioned(
                      child: _restButton(),
                    )
                    ],), 
                  
                  Stack(
                    alignment: Alignment.center,
                    children: [
                    Image.asset('assets/images/buttonPlus.png',width: 150),
                    Positioned(
                      right: 2,
                      child: _incrementButton(),
                    ),
                  ]),
                ],
              )
            ],
          ),
        ),
        bottomNavigationBar: BottomAppBar(
          height: 50,
          child: Text(
            '@2025 Emre Can ERDOĞAN',
            textAlign: TextAlign.center,
            ),
          
        ),
      );
  }

  GestureDetector _restButton() {
    return GestureDetector(
                      onTap: _restCounter,
                      child: Container(
                        width: 130,
                        height: 130,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(60),
                        ),
                      ),
                    );
  }

  GestureDetector _incrementButton() {
    return GestureDetector(
                  onTap: _incrementCounter,
                  child: Container(
                    width: 136,
                    height: 136,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(60),
                      ),
                  ),
                );
  }

  Text _counterText() {
    return Text(
                  '$_counter',
                  style: TextStyle(
                    fontFamily: 'Bungee',
                    fontSize: 66,
                    color: Color.fromARGB(255, 255, 255, 255)
                  ),
                );
  }
}  