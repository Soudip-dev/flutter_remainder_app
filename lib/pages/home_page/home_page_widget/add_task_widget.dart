import 'package:flutter/material.dart';
import 'package:remainder_app/utils/app_colors.dart';

class AddTaskWidget extends StatelessWidget {
  const AddTaskWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return  Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                   addtask_section(context),
                   addtask_section(context),
                  
                 ],
               );
  }


  Container addtask_section(BuildContext context) {
    return Container(
                   height: 125,
                   width:  MediaQuery.of(context).size.width * 0.42,
                                  decoration: BoxDecoration(
               color: Colors.white,
               borderRadius: BorderRadius.circular(20),
               border: Border.all(width: 1)
             )
             ,
             padding: EdgeInsets.all(8),
             child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
              Row(children: [
              Text("Indiviual Task")
              ],),
              Row(children: [
              Text("Buat tugas individu\nmu sekarang juga",style: TextStyle(fontSize: 11,color: AppColors.grayfontColor),)
              ],),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
               Container(
                height: 35,
                width: 85,
                decoration: BoxDecoration(
                  color: AppColors.darkYellowfontColor,
                  borderRadius: BorderRadius.circular(20)
                ),
                child: Center(
                  child: Text("Create Task",style: TextStyle(fontSize: 13,
                  color:AppColors.grayfontColor,fontWeight: FontWeight.w500),),
                ),
               )
              ],),
             ],),
                 );
  }



}