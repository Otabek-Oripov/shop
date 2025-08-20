import 'package:flutter/material.dart';
import 'package:nimadirda/screens/widgets/CategoriyDisplay.dart';
import 'package:nimadirda/screens/widgets/image_slider.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  int currentSlider = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 35,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white,
                      padding: EdgeInsets.all(15)
                    ),
                    onPressed: () {},
                    icon: Icon(Icons.grid_view_rounded,size: 30,)
                  ), IconButton(
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white,
                      padding: EdgeInsets.all(15)
                    ),
                    onPressed: () {},
                    icon: Icon(Icons.notifications_outlined,size: 30,)
                  ),
                ],
              ),
              SizedBox(height: 20,),
              SearchBar(),
              SizedBox(height: 20,),
              ImageSlider(onChange: (value){
                setState(() {
                  currentSlider = value;
                });
              }, currentSlide: currentSlider),
              SizedBox(height: 20,),
              Categoriydisplay()
            ],
          ),
        ),
      ),
    );
  }
}
