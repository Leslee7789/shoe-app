import 'package:flutter/material.dart';
import 'package:sneaker_hub/home_page.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
        Image.asset('Assets/swoosh.png') ,
        SizedBox(height: 25,),
        Text('Just Do It',style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),),
        SizedBox(height: 25,),
        Text('Everyone flies....aome just fly higher than others'),
        SizedBox(height: 25,),
        GestureDetector(
          onTap: () =>Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage(),)),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 15),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Text('Shop Now',style: TextStyle(color: Colors.white),),
            ),
            ),
        ),
        ],
      ),
    );
  }
}