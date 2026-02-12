import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class ScrollToHideWidgets extends StatefulWidget {
  final Widget widget;
  final Duration duration;
  final ScrollController controller;
  final double height;
  const ScrollToHideWidgets({
    Key? key,
    required this.widget,
    this.duration = const Duration(milliseconds: 200),
    required this.controller,
    required this.height,
  }):super(key: key);

  @override
  State<ScrollToHideWidgets> createState() => _ScrollToHideWidgetsState();
}

class _ScrollToHideWidgetsState extends State<ScrollToHideWidgets> {
  bool isVisible = true;
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(listener);
  }
  @override
  void dispose() {
    super.dispose();
    widget.controller.removeListener(listener);
  }
  void listener() {
   final direction = widget.controller.position.userScrollDirection;
   if(direction == ScrollDirection.forward){
     show();
   }
   else if(direction == ScrollDirection.reverse){
     hide();
   }
  }
  void show(){
   if(!isVisible) {
     setState(() {
       isVisible = true;
     });
   }
  }
  void hide(){
    if(isVisible) {
      setState(() {
        isVisible = false;
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: widget.duration,
      height: isVisible ? widget.height : 0,
      child: Wrap(children: [widget.widget])
    );
  }
}
