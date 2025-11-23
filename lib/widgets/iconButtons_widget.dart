import 'package:flutter/material.dart';

class IconButtonsWidget extends StatelessWidget {
  final VoidCallback onBackspacePressed;

  const IconButtonsWidget({
    Key? key,
    required this.onBackspacePressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: Icon(Icons.access_time, color: Colors.grey),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.straighten, color: Colors.grey),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.grid_on, color: Colors.grey),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.backspace_outlined, color: Colors.lightGreenAccent),
            onPressed: onBackspacePressed,
          ),
        ],
      ),
    );
  }
}