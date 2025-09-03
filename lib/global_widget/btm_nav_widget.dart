import 'package:flutter/material.dart';

class BtmNavWidget {
  static BottomNavigationBar btmNavWidget(
      {required int selectedIndex,
      required Function(int) onDestinationSelected}) {
    return BottomNavigationBar(
      currentIndex: selectedIndex,
      onTap: onDestinationSelected,
     items:  [
        BottomNavigationBarItem(
          icon: Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8)
              // ,color: Colors.blue
            ),
            child:  Icon(Icons.home,color: Colors.grey.shade700,size: 28),),
            label: "Home"
          
        ),
        BottomNavigationBarItem(
          icon: Container(
          
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8)
              // ,color: Colors.blue
            ),
            child: Icon(Icons.stacked_bar_chart_rounded,color: Colors.grey.shade700,size: 28,),),
            label: "Chart"
          
        ),
         BottomNavigationBarItem(
          icon: Container(
          
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8)
              // ,color: Colors.blue
            ),
            child: Icon(Icons.calendar_month_outlined,color: Colors.grey.shade700,size: 28,),),
            label: "Calender"
          
        ),
          BottomNavigationBarItem(
          icon: Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8)
              // ,color: Colors.blue
            ),
            child:  Icon(Icons.notification_add,color: Colors.grey.shade700,size: 28),),
            label: "Notification"
          
        ),
        BottomNavigationBarItem(
          icon: Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8)
              // ,color: Colors.blue
            ),
            child:   Icon(Icons.person,color: Colors.grey.shade700,size: 28,),),
            label: "Profile"
          
        ),
      ],
    );
  }

}