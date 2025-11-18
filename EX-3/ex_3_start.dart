import 'package:flutter/material.dart';

List<String> images = [
  "assets/w4-s2/bird.jpg",
  "assets/w4-s2/bird2.jpg",
  "assets/w4-s2/insect.jpg",
  "assets/w4-s2/girl.jpg",
  "assets/w4-s2/man.jpg",
];

void main() => runApp(MaterialApp(
      debugShowCheckedModeBanner: false, // Why this line ? Can you explain it ? ANSWER: this line disables the little red debug banner
      home: ImageViewer(),
    ),
  );

class ImageViewer extends StatefulWidget {
  @override
  State<ImageViewer> createState() => _ImageViewerState();  
}

class _ImageViewerState extends State<ImageViewer>{
  int currentImageIndex = 0;

  void showNextImage(){
    setState(() {
      if(currentImageIndex < images.length - 1){
        currentImageIndex++;
      }
    });
  }

  void showPreviousImage(){
    setState(() {
      if(currentImageIndex > 0){
        currentImageIndex--;
      }
    });
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
        backgroundColor: Colors.green[50],
        appBar: AppBar(
          backgroundColor: Colors.green[400],
          title: const Text('Image viewer'),
          actions: <Widget>[
            IconButton(
              icon: const Icon(Icons.navigate_before),
              tooltip: 'Go to the previous image',
              onPressed: showPreviousImage,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 50, 0),
              child: IconButton(
                icon: const Icon(Icons.navigate_next),
                tooltip: 'Go to the next image',
                onPressed: showNextImage,
              ),
            ),
          ],
        ),
        body: Image.asset(images[currentImageIndex]),
    );
  }
}


