import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:untitled12/pages/info_page.dart';
import 'package:untitled12/utils/play_animation_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;

  bool hide = false;

  @override
  void initState(){
    super.initState();
    _scaleController = AnimationController(vsync: this, duration: const Duration(milliseconds: 300));
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 30.0,
    ).animate(_scaleController)
    ..addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Navigator.push(context, PageTransition(child: const InfoPage(), type: PageTransitionType.fade));
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
    _scaleController.dispose();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        
        decoration: const BoxDecoration(
          image: DecorationImage(image: AssetImage('assets/images/чай зеленый.jpg',),
          fit: BoxFit.cover)
        ),
        child: Column(
          children: [
            const SizedBox(height: 120,),
            const PlayAnimatonWidget(delay: 1.1, child: Text('Просмотрим список чаепитий на месяц', style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold, color: Colors.white),),),
            const SizedBox(height: 20,),
            const PlayAnimatonWidget(delay: 1.2, child: Text('fsahhd gdheyfs wyergjfs sdh ghdfghs', style: TextStyle(fontSize: 22, color: Colors.white60)),),
            const SizedBox(height: 300),

PlayAnimatonWidget(delay: 1.4, child: InkWell(
  onTap: () {
    setState(() {
      hide = true;
    });
    _scaleController.forward();
  },
  child: AnimatedBuilder(animation: _scaleController, builder: (context, child) => Transform.scale(
    scale: _scaleAnimation.value,
    child: Container(
width: double.infinity,
                height: 40,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.red, width: 1),
                  borderRadius: BorderRadius.circular(50),
                  color: Colors.white,
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                   Text('Посмотреть', style: TextStyle(color: Colors.black),),
                   SizedBox(width: 50,),
                  Icon(Icons.arrow_forward_ios),
                ],),
      ),
    ),
  ),),
),
          ],
),
      ),
    );
      

            
              // child: Container(
              //   width: double.infinity,
              //   height: 40,
              //   decoration: BoxDecoration(
              //     border: Border.all(color: Colors.red, width: 1),
              //     borderRadius: BorderRadius.circular(50),
              //     color: Colors.white,
              //   ),
              //   child: const Row(
              //     mainAxisAlignment: MainAxisAlignment.center,
              //     children: [
              //      Text('Посмотреть', style: TextStyle(color: Colors.black),),
              //      SizedBox(width: 50,),
              //     Icon(Icons.arrow_forward_ios),
              //   ],),
                
  


  }
}