import 'package:flutter/material.dart';
import 'package:nti_task_2/Widgets/grid_view_item.dart';
import 'package:nti_task_2/Widgets/list_view_item.dart';
import 'package:nti_task_2/Widgets/page_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      drawer: Drawer(),
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: Text(
          "ShopFlutter",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [Icon(Icons.search), SizedBox(width: 20)],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 150,
                child: PageView(
                  controller: PageController(
                    viewportFraction: 0.85,
                    initialPage: 1,
                  ),

                  children: [PageItem(), PageItem(), PageItem()],
                ),
              ),
              SizedBox(height: 20),
              Text(
                "Categories",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              SizedBox(height: 10),
              SizedBox(
                height: 120,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    ListViewItem(
                      category: 'Clothing',
                      color: Colors.blueAccent,
                    ),
                    ListViewItem(
                      category: 'Electronics',
                      color: Colors.orangeAccent,
                    ),
                    ListViewItem(category: 'Home', color: Colors.orangeAccent),
                    ListViewItem(
                      category: 'Sports',
                      color: Colors.orangeAccent,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Text(
                "Featured Products",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              SizedBox(height: 10),
              SizedBox(
                height: 400,
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    childAspectRatio: 0.6,
                  ),
                  itemCount: 6,
                  itemBuilder: (context, index) => GridViewItem(),
                ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_rounded),
            label: 'Cart',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Person'),
        ],
      ),
    );
  }
}
