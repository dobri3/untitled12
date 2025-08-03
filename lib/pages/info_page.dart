import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:untitled12/pages/detail_item_page.dart';
import 'package:untitled12/utils/play_animation_widget.dart';

import '../models/item.dart';
// import 'package:sidebarx/sidebarx.dart';

class InfoPage extends StatefulWidget {
  const InfoPage({super.key});

  @override
  State<InfoPage> createState() => _InfoPageState();
}

class _InfoPageState extends State<InfoPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(250, 240, 122, 1),
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Tea',
          style: TextStyle(
            color: Colors.blue[300],
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        leading: 
        // GestureDetector(
        //   onTap: SidebarX(
        //     controller: SidebarXController(selectedIndex: 0),
        //     items: const [
        //       SidebarXItem(icon: Icons.home, label: 'Home'),
        //       SidebarXItem(icon: Icons.search, label: 'Search'),
        //     ],
        //   ),
        // child:
         IconButton(
           color: Colors.blue[300], onPressed: () {}, icon: const Icon(Icons.menu),
        ),
        actions: [
          Padding(padding: const EdgeInsets.all(10),
          child: Container(
            width: 35,
              height: 35,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              image: const DecorationImage(image: AssetImage('assets/images/чай черный.jpg'),
              fit: BoxFit.cover),
            ),
            child: Transform.translate(offset: const Offset( 15, -15),
            child: Container(
              margin: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                border: Border.all(width: 3, color: Colors.white),
                shape: BoxShape.circle,
                color: Colors.blue[300]
              ),
            ),
            ),
          ),
          )
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              
        
              Container(
                padding: const EdgeInsets.symmetric(vertical: 5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: Colors.white,
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    prefixIcon: Icon(Icons.search, color: Colors.grey,),
                    hintText: 'Найти мероприятие',
                    hintStyle: TextStyle(color: Colors.grey)
                  ),
                ),
              ),
              const SizedBox(height: 30,),
              // PlayAnimatonWidget(delay: 1.2, child: makeItemWidget(
              //   imagePath: 'assets/images/чай зеленый.jpg',
              //   date: 19,
              //   month: "JAN",
              //   time: '21:00'
              // ),
              // ),
             Container(
              height: 800,
              width: 500,
               child: ListView.separated(
                separatorBuilder: (_, index) => const SizedBox(height: 15),
                scrollDirection: Axis.vertical,
                itemCount: items.length,              
                itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: (){
                    final item = items[index];
                          Navigator.of(context).push(
                            PageRouteBuilder(pageBuilder: (context, animation, secondaryAnimation) => DetailItemPage(item: item),
                            transitionsBuilder: (context, animation, secondaryAnimation, child) {
                              return FadeTransition(opacity: animation, child: child);
                            },
                            ),
                          );
                  },
                  child: PlayAnimatonWidget( delay: 1.2, child: makeItemWidget(imagePath: items[index].itemImagePath, 
                                        date: items[index].itemDate, 
                                        time: items[index].itemTime, 
                                        month: items[index].itemMonth),)
                );
                }),
             ),
          ],
            ),
              ),
            
        
          ),
        );

  }
}

Widget makeItemWidget({imagePath, date, month, time}){
  return Row(
    children: [
      Container(
        height: 60,
          width: 60,
        margin: const EdgeInsets.only(right: 20),
        child: Column(
          children: [
            Text(
              date.toString(),
              style: const TextStyle(
                color: Colors.blue,
                fontSize: 25,
                fontWeight: FontWeight.bold
              ),
            ),
            Text(
              month,
              style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold
              ),
            ),
          ],
        ),
      ),
      Expanded(child: Container(
        height: 220,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: DecorationImage(
            image: AssetImage(imagePath),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(colors: [
              Colors.black.withOpacity(.4),
              Colors.black.withOpacity(.1)
            ])
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const Text(
                'Чай',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20
                ),
              ),
              const SizedBox(height: 10,),
              Row(
                children: [
                  const Icon(Icons.access_time, color: Colors.white,),
                  const SizedBox(width: 5,),
                  Text(time, style: const TextStyle(
                    color: Colors.white,
                  ),)
                ],
              )
            ],
          ),
        ),
      )),
    ],
  );
}
