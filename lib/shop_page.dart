import 'package:flutter/material.dart';
import 'package:sneaker_hub/components/shoe_tile.dart';
import 'package:sneaker_hub/models/Shoe.dart';


class ShopPage extends StatelessWidget {
   ShopPage({super.key});
 

  final List<Shoe> shoes = [
    Shoe(
      name: 'Nike Air Max',
      price: 299.99,
      image: 'assets/shoe1.jpg',
      description: 'Comfortable running shoe',
    ),

    Shoe(
      name: 'Adidas Ultraboost',
      price: 249.99,
      image: 'assets/shoe2.jpg',
      description: 'Lightweight and stylish',
    ),

    Shoe(
      name: 'Puma RS-X',
      price: 199.99,
      image: 'assets/shoe3.jpg',
      description: 'Modern streetwear design',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Column(
        children: [
          //search bar
          SizedBox(height: 50,),
           Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: Colors.grey[400],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('search'),
                Icon(Icons.search),
              ],
            ),
           ),
           SizedBox(height: 25,),
          //Text
          Text('Everyone flies,but some fly a little higher than others'),
          SizedBox(height: 20,),
          //hotpicks
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Hot picks🔥',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 24),),
                Text('see more',style: TextStyle(color: Colors.blue),),
              ],
            ),
          ),
        Expanded(
          child: ListView.builder(
            itemCount: shoes.length,
            itemBuilder: (context, index) {
            return ShoeTile(shoe: shoes[index]);
          },),
        )
        ],
      ),
    );
  }
}