
import 'package:flutter/material.dart';

import 'package:remainder_app/global_widget/btm_nav_widget.dart';
import 'package:remainder_app/pages/home_page/home_page_widget/add_task_widget.dart';
import 'package:remainder_app/pages/home_page/home_page_widget/task_con_widget.dart';
import 'package:remainder_app/pages/home_page/home_page_widget/today_task_widget.dart';
import 'package:remainder_app/utils/app_colors.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  SizedBox spacer([double height = 20])=> SizedBox(height: height,);
    int index = 0;
    List<String> imagePathList =["assets/images/butter_fly_image.jpg","assets/images/horse_image.jpg", "assets/images/panda_image.jpg"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
      ),
      bottomNavigationBar: BtmNavWidget.btmNavWidget(selectedIndex: index, onDestinationSelected: (value){
        setState(() {
          index = value;
        });
      }),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        color:Colors.white24,
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
                 Text("Hello Soudip",style: TextStyle(fontSize: 35,color: AppColors.darkYellowfontColor),),
                 Text("Let's Manage Your Task",style: TextStyle(fontSize: 32,color: AppColors.grayfontColor),),
                 spacer(35),
                 Text("Add Task",style: TextStyle(fontSize: 20, ),),
                 spacer(10),
                AddTaskWidget(),
                 spacer(),
                 Text("My Task",style: TextStyle(fontSize: 20, ),),
                 spacer(10),
                 TaskConWidget(imagePathList: imagePathList,),
                  spacer(),
                 Text("My Task Today",style: TextStyle(fontSize: 20, ),),
                 spacer(10),
                TodayTaskWidget(imagePathList: imagePathList,),
                 spacer(),
                
                 
          ],),
        ),
      ),
    );
  }


}