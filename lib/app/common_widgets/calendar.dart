import 'package:flutter/material.dart';
import 'package:flutter_calendar_carousel/flutter_calendar_carousel.dart';
import 'package:intl/intl.dart';

class ShowCalendar{
  static calendar({required DateTime currentDate,required Function(DateTime) onDateSelected, bool? weekFormat,  double? height,  DateTime? selectedDate})=>
      Container(
        height: height,
        margin: EdgeInsets.all(18),
        padding: EdgeInsets.symmetric(vertical: 8,horizontal: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20), // rounded corners
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              spreadRadius: 2,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child:


        CalendarCarousel(
          onDayPressed: (date, events) {
            onDateSelected(date);
          },
          selectedDateTime: selectedDate ?? currentDate,
          todayButtonColor: Colors.transparent,
          selectedDayButtonColor: Color(0xff2850F1),
          selectedDayBorderColor: Color(0xff2850F1),
          // selectedDayBorderRadius: BorderRadius.circular(8),
          daysBorderRadius:BorderRadius.circular(6) ,
          weekFormat: weekFormat ?? true ,
          isScrollable: false,
          // dayButtonColor: Colors.lightGreen,

          daysHaveCircularBorder: true, // disable default circle


          customDayBuilder: (
              bool isSelectable,
              int index,
              bool isSelectedDay,
              bool isToday,
              bool isPrevMonthDay,
              TextStyle textStyle,
              bool isNextMonthDay,
              bool isThisMonthDay,
              DateTime day,
              ) {


            if (isPrevMonthDay || isNextMonthDay) {

              return Center(
                child: Text(
                  '${day.day}',
                  style: TextStyle(color: Colors.grey[400]),
                ),
              );
            }

            if (isSelectedDay) {

              return Container(
                decoration: BoxDecoration(
                   // color: Colors.blue,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Center(
                  child: Text(
                    '${day.day}',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                  ),
                ),
              );
            }

            return Center(
              child: Text(
                '${day.day}',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 11,
                ),
              ),
            );


          },


          headerTextStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
          leftButtonIcon: Container(
              // alignment: Alignment.center,
              padding: EdgeInsets.only(left: 6,top: 4,bottom: 4),
              decoration: BoxDecoration(
                  border: Border.all(

                      color: Colors.grey
                  ),
                  borderRadius: BorderRadius.circular(6)
              ),
              child: Icon(Icons.arrow_back_ios, size: 14, color: Colors.black87)),
          rightButtonIcon: Container(
              // alignment: Alignment.center,
              padding: EdgeInsets.only(right: 3,left:3,top: 4,bottom: 4),
              decoration: BoxDecoration(
                  border: Border.all(

                      color: Colors.grey
                  ),
                  borderRadius: BorderRadius.circular(6)
              ),
              child: Icon(Icons.arrow_forward_ios, size: 14, color: Colors.black87)),
          headerText: DateFormat("MMMM - yyyy").format(currentDate ),
          weekdayTextStyle: TextStyle(
            fontWeight: FontWeight.w500,
            color: Colors.black,
            fontSize: 10
          ),
          weekDayFormat: WeekdayFormat.short,
          headerMargin: EdgeInsets.symmetric(vertical: 6),
        ),

      );



}





