import 'package:flutter/material.dart';

class ImageSlider extends StatelessWidget {
  final Function(int) onChange;
  final int currentSlide;

  const ImageSlider({
    super.key,
    required this.onChange,
    required this.currentSlide,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          height: 220,
          width: double.infinity,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: PageView(
              scrollDirection: Axis.horizontal,
              allowImplicitScrolling: true,
              physics: ClampingScrollPhysics(),
              children: [
                Image.asset("images/shoes.jpg", fit: BoxFit.cover),
                Image.asset("images/headphones.png", fit: BoxFit.cover),
                Image.asset("images/clothes.png", fit: BoxFit.cover),
                Image.asset("images/women.png", fit: BoxFit.cover),
                Image.asset("images/pc.png", fit: BoxFit.cover),
              ],
            ),
          ),
        ),
        Positioned.fill(
          top:170,
          child: Align(
            alignment: Alignment.center,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                5,
                (index) => AnimatedContainer(
                  duration: Duration(microseconds: 300),
                  width: currentSlide == index ? 15 : 8,
                  height: 8,
                  margin: EdgeInsets.only(right: 3),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: currentSlide == index?Colors.black:Colors.transparent,
                    border: Border.all(color: Colors.black)
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
