import 'package:flutter/material.dart';
import 'package:sneaker_hub/models/Shoe.dart';

class ShoeTile extends StatelessWidget {
  final Shoe shoe;

  const ShoeTile({super.key, required this.shoe});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          //shoe image
          Container(
            width: 100,
            height: 100,
            child: Image.asset(shoe.image),
          ),
          SizedBox(width: 20,),
          //shoe details
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(shoe.name, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
              SizedBox(height: 10,),
              Text('\$${shoe.price}', style: TextStyle(fontSize: 16),),
              SizedBox(height: 10,),
              Text(shoe.description, style: TextStyle(fontSize: 14, color: Colors.grey[600]),),
            ],
          )
        ],
      )
    );
  }
}