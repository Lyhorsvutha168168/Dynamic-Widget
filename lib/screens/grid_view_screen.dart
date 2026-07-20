import 'package:flutter/material.dart';

class GridViewScreen extends StatefulWidget {
  const GridViewScreen({super.key});

  @override
  State<GridViewScreen> createState() => _GridViewScreenState();
}

class _GridViewScreenState extends State<GridViewScreen> {
  List<String> imageList = [];
  bool isGridCount = true;

  @override
  void initState() {
    _data();
    super.initState();
  }

  _data() {
    imageList.add("assets/images/Nature.webp");
    imageList.add("assets/images/Nature1.jpg");
    imageList.add("assets/images/Nature2.jpg");
    imageList.add("assets/images/Nature3.jpg");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
          onPressed: (){
          setState(() {
            isGridCount = !isGridCount;
          });
      },
        child: isGridCount ?
        Icon(Icons.ac_unit, color: Colors.white)

        : Icon(Icons.grid_4x4_rounded, color: Colors.white)
        ,
      ),
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Grid View Screen", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),

      body: isGridCount
          ? _gridViewCount(imageList)
          : _gridViewExtent(imageList),
    );
  }

  Widget _gridViewCount(List<String> images) {
    return GridView.count(
      crossAxisCount: 3,
      mainAxisSpacing: 4,
      crossAxisSpacing: 10,
      padding: EdgeInsets.all(10),
      children: List.generate(images.length, (i) {
        return Image.asset(images[i]);
      }),
    );
  }

  _gridViewExtent(List<String> images) {
    return GridView.extent(
      maxCrossAxisExtent: 250,
      mainAxisSpacing: 4,
      crossAxisSpacing: 10,
      padding: EdgeInsets.all(10),
      children: List.generate(images.length, (index) {
        return Image.asset(images[index]);
      }),
    );
  }
}
