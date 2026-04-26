import 'package:flutter/material.dart';

class GridViewItem extends StatelessWidget {
  const GridViewItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      width: 100,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey, width: 1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Container(
            margin: EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.blueGrey,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Image.network(
                'https://freepngimg.com/save/27428-nike-shoes-transparent-background/800x587',
                width: 100,
                height: 100,
              ),
            ),
          ),
          Text(
            "Sports Shoes\n\$99.99",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          MaterialButton(
            onPressed: () {},
            minWidth: 20,
            height: 20,
            color: Colors.blue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text("Add to Cart"),
          ),
        ],
      ),
    );
  }
}
