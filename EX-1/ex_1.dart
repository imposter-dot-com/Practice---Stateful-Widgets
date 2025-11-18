import 'package:flutter/material.dart';

void main() => runApp(
  MyApp()
);

class MyApp extends StatelessWidget{
  const MyApp({super.key});
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Text("Custom Button"),),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Button(),
            SizedBox(height: 20),
            Button(),
            SizedBox(height: 20),
            Button(),
          ],
        )
      )
    );
  }
}

class Button extends StatefulWidget {
  const Button({super.key});

  @override
  State<Button> createState() => _ButtonState();  
}

class _ButtonState extends State<Button> {
  bool _selected = false;

  String get labelText => _selected ? 'Selected' : 'Not Selected';
  Color get textColor => _selected ? Colors.white : Colors.black;
  Color get backgroundColor => _selected ? Colors.blue[500]! : Colors.blue[50]!;

  void onTap() {
    setState(() {
      _selected = !_selected;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
            width: 400,
            height: 100,
            child: ElevatedButton(
              onPressed: onTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: backgroundColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Center(
                child: Text(
                  labelText,
                  style: TextStyle(color: textColor, fontSize: 18),
                ),
              ),
            ),
          ),
    );
    }
}
