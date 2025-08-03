import 'package:flutter/material.dart';
import 'package:untitled12/models/item.dart';

class DetailItemPage extends StatelessWidget {
  final Item item;

  const DetailItemPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.lightBlue, title: Text(item.itemTitle), centerTitle: true,),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
          Container(
            height: 250,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(image: AssetImage(item.itemImagePath), fit: BoxFit.cover)
            ),
          ),
          Center(child: Text('Описание чая', style: TextStyle(fontSize: 20),)),
          const SizedBox(height: 5,),
           Text("${item.itemDescription}", textAlign: TextAlign.justify, style: TextStyle(),),
           ],
        ),
      ),
    );
  }
}