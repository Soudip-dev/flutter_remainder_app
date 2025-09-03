import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:remainder_app/utils/app_colors.dart';

class TaskConWidget extends StatelessWidget {
   List<String> imagePathList;
   TaskConWidget({super.key,required this.imagePathList});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
                 scrollDirection: Axis.horizontal,
                 child: Row(children: [
                  task_containt(context),
                  task_containt(context),
                  task_containt(context),
                 ],),
               );
  }


  Container task_containt(BuildContext context) {
    return Container(
                  height: 125,
                 width:  MediaQuery.of(context).size.width * 0.65,
                 margin: EdgeInsets.only(right: 15),
                 padding: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                                decoration: BoxDecoration(
             color: AppColors.lightYellowcolor,
             borderRadius: BorderRadius.circular(20),
             
             ),
child: Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
  Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
    Text("UI Design Mobile App",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),),
    Text("Ayo selesaikan task mu,\ntingga sedikit lagi!!",style: TextStyle(
      fontSize: 12,color: AppColors.grayfontColor,
      fontWeight: FontWeight.w500
      ),),

      Row(children: [
       ...imagePathList.map((element){
            return Align(
              widthFactor: 0.6,
              child: CircleAvatar(
                radius: 15,
                backgroundImage: AssetImage(element),
              ),
            );
       }),
      ],)
    
  ]
  
  ),
   CircularPercentIndicator(
    
                    radius: 30.0,
                    lineWidth: 5.0,
                    percent: 0.75,
                    center:  Text("75%"),
                    progressColor: AppColors.lightPerpulColor,
                  )


],
),
              );
  }


}