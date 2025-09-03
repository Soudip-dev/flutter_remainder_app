import 'package:flutter/material.dart';
import 'package:remainder_app/utils/app_colors.dart';

class TodayTaskWidget extends StatelessWidget {
  final List<String> imagePathList ;
  const TodayTaskWidget({super.key, required this.imagePathList});

  @override
  Widget build(BuildContext context) {
    return  SizedBox(
                  width: double.infinity,
                   child: Wrap(
                    runSpacing: 15,
                    // spacing: 12,
                    alignment: WrapAlignment.spaceBetween,
                    
                    
                    children: [
                      
                      today_task_containt(context,index: 1),
                      today_task_containt(context,index: 2),
                      today_task_containt(context,index: 3  ),
                      today_task_containt(context,index: 4),
                      
                   
                    ],
                   ),
                 );
  }




  Container today_task_containt(BuildContext context, {required int index}) {
    return Container(
                   height: 170,
                   width:  MediaQuery.of(context).size.width * 0.43,
                   
                   padding: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                                  decoration: BoxDecoration(
                                color:index % 2 == 0 ? AppColors.lightGreencolor: AppColors.lightYellowcolor,
                                borderRadius: BorderRadius.circular(20),
                                
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                 Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  children: [
                  Text("Make a Wireframe",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15,),),
                  Text("Membuat wireframe\n untuk aplikasi mobile",style: TextStyle(fontSize: 12,color: AppColors.grayfontColor),),
                   Row(
                     children: [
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
                             ],),
                      SizedBox(width: 10,),
                      Text("more...",style: TextStyle(fontSize: 10,),)
                    
                     ],
                   )
                                 ],),
                Column(children: [
                  Container(
                    height: 12,
                    width: 12,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(width: 0.5)
                    ),
                    child: Icon(Icons.done,size: 10,)),
                    SizedBox(height: 25,),
                                     RotatedBox(
                quarterTurns: 1, // Rotates by 90 degrees clockwise
                child: const Text(
                  '08.30am - 11.00am',
                  style: TextStyle(fontSize: 8),
                ),
              ),
                ],)
                                ],),
                 );
  }



}