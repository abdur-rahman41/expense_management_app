import 'package:flutter/material.dart';
import 'package:flutter_calendar_carousel/flutter_calendar_carousel.dart';
import 'package:flutter_calendar_carousel/classes/event.dart';
import 'package:intl/intl.dart'; // For weekday calculation

DateTime _currentDate = DateTime.now();
EventList<Event> _markedDateMap = EventList<Event>(events: {});

Widget widget() {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 16.0),
    child: CalendarCarousel<Event>(
      onDayPressed: (DateTime date, List<Event> events) {
        _currentDate = date;
      },
      weekendTextStyle: TextStyle(color: Colors.red),
      thisMonthDayBorderColor: Colors.grey,
      selectedDateTime: _currentDate,
      daysHaveCircularBorder: false,
      height: 420.0,
      weekFormat: false,
      markedDatesMap: _markedDateMap,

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
        // Get start and end of the week for the selected date
        DateTime startOfWeek =
        _currentDate.subtract(Duration(days: _currentDate.weekday % 7));
        DateTime endOfWeek =
        startOfWeek.add(Duration(days: 6));

        bool isInSelectedWeek =
            day.isAfter(startOfWeek.subtract(Duration(days: 1))) &&
                day.isBefore(endOfWeek.add(Duration(days: 1)));

        return Container(
          margin: EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: isInSelectedWeek ? Colors.blue.withOpacity(0.3) : null,
            borderRadius: BorderRadius.circular(6),
          ),
          alignment: Alignment.center,
          child: Text(
            '${day.day}',
            style: TextStyle(
              color: isSelectedDay
                  ? Colors.white
                  : isToday
                  ? Colors.orange
                  : Colors.black,
              fontWeight: isSelectedDay ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        );
      },
    ),
  );
}
