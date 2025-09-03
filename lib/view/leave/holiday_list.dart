import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:swc/bloc/leaveBloc/leaveBloc.dart';
import 'package:swc/const%20/strings.dart';
import 'package:swc/utils/color.dart';
import 'package:swc/utils/utils.dart';
import 'package:table_calendar/table_calendar.dart';


class HolidayList extends StatefulWidget {
  const HolidayList({super.key});

  @override
  State<HolidayList> createState() => _HolidayListState();
}

class _HolidayListState extends State<HolidayList> {
  
   bool calendarView=false;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LeaveBloc, LeaveState>(
      listener: (context, state){

      },
      builder: (context, state){
        if(state is HolidayListDataState){
          CalendarFormat _calendarFormat = CalendarFormat.month;
          DateTime _selectedDay = DateTime.now();
          DateTime _focusedDay = DateTime.now();
          final Map<DateTime, Color> specialDates = {
            DateTime(2025, 2, 14): Colors.red, // Valentine's Day
            DateTime(2025, 3, 20): Colors.green, // Some custom event
            DateTime(2025, 4, 10): Colors.blue, // Another event
          };
          DateTime today = DateTime.now();

          // Define holiday dates
          final List<DateTime> holidays = [
            DateTime(2025, 1, 26),  // Republic Day (Example)
            DateTime(2025, 3, 29),  // Holi (Example)
            DateTime(2025, 8, 15),  // Independence Day (Example)
            DateTime(2025, 10, 2),  // Gandhi Jayanti (Example)
            DateTime(2025, 12, 25), // Christmas (Example)
          ];

          Color hexToColor(String hex) {
            hex = hex.replaceAll("#", ""); // Remove # if present

            if (hex.length == 6) {
              hex = "FF$hex"; // Add Alpha if missing (default: fully opaque)
            }

            return Color(int.parse("0x$hex")); // Convert to Color
          }

          DateTime _normalizeDate(DateTime date) {
            return DateTime(date.year, date.month, date.day);
          }

          final Map<DateTime, Color> highlightDates = {};
          final List<Map<String, dynamic>> holidaysList=[];
          //for leave application
          for(int i=0; i<state.employeeHolidayListData!.data!.leaveApplications!.length; i++){
            DateFormat format = DateFormat("yyyy-MM-dd"); // Adjust format if needed
            DateTime start = format.parse(state.employeeHolidayListData!.data!.leaveApplications![i].fromDate!);
            DateTime end = format.parse(state.employeeHolidayListData!.data!.leaveApplications![i].toDate!);
            for (DateTime date = start; date.isBefore(end) || date.isAtSameMomentAs(end); date = date.add(Duration(days: 1))) {
              highlightDates.addAll({date : hexToColor(state.employeeHolidayListData!.data!.leaveApplications![i].colorCode!)});
            }
            print("dates: $highlightDates");
          }

          //for holidays
          for(int i=0; i<state.employeeHolidayListData!.data!.holidays!.length; i++){
            DateFormat format = DateFormat("yyyy-MM-dd"); // Adjust format if needed
            DateTime start = format.parse(state.employeeHolidayListData!.data!.holidays![i].fromDate!);
            DateTime end = format.parse(state.employeeHolidayListData!.data!.holidays![i].toDate!);
            for (DateTime date = start; date.isBefore(end) || date.isAtSameMomentAs(end); date = date.add(Duration(days: 1))) {
              highlightDates.addAll({date : hexToColor('#008000')});
            }
            print("dates: $highlightDates");
            holidaysList.add({"Name": state.employeeHolidayListData!.data!.holidays![i].name, "From Date":state.employeeHolidayListData!.data!.holidays![i].fromDate, "To Date":state.employeeHolidayListData!.data!.holidays![i].toDate, "Day(s)":state.employeeHolidayListData!.data!.holidays![i].day, "Description":state.employeeHolidayListData!.data!.holidays![i].holidayDescripion});
            print('holidays list: $holidaysList');
          }
          List<String> tableHeaders = holidaysList.first.keys.toList();

          // week off days
          List<int> weekOffzdays=[];
          if(state.employeeHolidayListData!.data!.offDays![0].sun=="1"){
            weekOffzdays.add(7);
          }if(state.employeeHolidayListData!.data!.offDays![0].mon=="1"){
            weekOffzdays.add(1);
          }if(state.employeeHolidayListData!.data!.offDays![0].tue=="1"){
            weekOffzdays.add(2);
          }if(state.employeeHolidayListData!.data!.offDays![0].wed=="1"){
            weekOffzdays.add(3);
          }if(state.employeeHolidayListData!.data!.offDays![0].thu=="1"){
            weekOffzdays.add(4);
          }if(state.employeeHolidayListData!.data!.offDays![0].fri=="1"){
            weekOffzdays.add(5);
          }if(state.employeeHolidayListData!.data!.offDays![0].sat=="1"){
            weekOffzdays.add(6);
          }
          int currentYear= DateTime.now().year;
          DateTime date = DateTime(currentYear, 1, 1);

          // Loop through the whole year
          while (date.year == currentYear) {
            for(int k=0; k<weekOffzdays.length; k++){
              if (date.weekday == weekOffzdays[k]) {
                highlightDates.addAll({date : Colors.pink});
              }
            }
            date = date.add(const Duration(days: 1));
          }

          // leave types with colour
          Map<String, Color> leaveColor={
            "SICK LEAVE" : hexToColor('#ff0000'),
            "ANNUAL LEAVE": hexToColor('#003366'),
            "HOLIDAY LEAVE": hexToColor('#008000'),
            "UNPAID HOLIDAY": hexToColor('#ff4500'),
            "MATERNITY LEAVE": hexToColor('#ffbf00'),
            "PATERNITY LEAVE": hexToColor('#ffbf00'),
            "NATIONAL HOLIDAY": hexToColor('#ffff00'),
            "COMPASSIONATE LEAVE": hexToColor('#800080'),
            "WORK FROM HOME": hexToColor('#008080'),
            "TRAINING LEAVE": hexToColor('#87ceeb'),
            "ADMINISTRATIVE LEAVE": hexToColor('#808080'),
            "WEEK OFF DAYS": Colors.pink
          };
          return Scaffold(
            appBar: AppBar(
              backgroundColor: homeScreenBgColor,
              leading: BackButton(
                color: Colors.black,
                onPressed: (){
                  Navigator.pop(context);
                },
              ),
              title: Text(holyDays,style: TextStyle(fontSize: 16.sp,fontWeight: FontWeight.w600),),
              actions: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(width: 1,color: primaryColor1),
                      shape: BoxShape.circle
                    ),
                    child: Center(
                      child: IconButton(
                          onPressed: (){
                            setState(() {
                              calendarView=!calendarView;
                            });
                          },
                          icon: calendarView?Icon(Icons.list_alt_outlined):Icon(Icons.calendar_month_outlined)),
                    ),
                  ),
                )
              ],
            ),
            body: calendarView?SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                child: Column(
                  children: [

                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TableCalendar(
                          firstDay: DateTime(2020),
                          lastDay: DateTime(2030),
                          focusedDay: today,
                          selectedDayPredicate: (day) => isSameDay(today, day),
                          onDaySelected: (selectedDay, focusedDay) {
                            setState(() {
                              today = selectedDay;
                            });
                          },
                          calendarBuilders: CalendarBuilders(
                            defaultBuilder: (context, date, _) {
                              DateTime normalizedDate = _normalizeDate(date);
                              if (highlightDates.containsKey(normalizedDate)) {
                                return Center(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: highlightDates[normalizedDate]!,
                                      shape: BoxShape.circle,
                                    ),
                                    padding: EdgeInsets.all(8),
                                    child: Text(
                                      '${date.day}',
                                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                );
                              }
                              return null;
                            },
                          ),
                          calendarStyle: CalendarStyle(
                            selectedDecoration: BoxDecoration(
                              color: Colors.blue, // Selected day color
                              shape: BoxShape.circle,
                            ),
                            todayDecoration: BoxDecoration(
                              color: Colors.blue.withOpacity(0.5), // Today’s color
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(
                      height: 500.h,
                      child: GridView.count(
                        crossAxisCount: 2,
                        padding: const EdgeInsets.all(8),
                        childAspectRatio: 5, // Controls height
                        children: leaveColor.entries.map((entry) {
                          return Row(
                            children: [
                              Container(
                                height: 10.h,
                                width: 10.h,
                                decoration: BoxDecoration(
                                  color: entry.value,
                                  borderRadius: BorderRadius.circular(2.r)
                                ),
                              ),
                              SizedBox(width: 5.w,),
                              Expanded(
                                child: Text(
                                  '${entry.key}',
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),

                  ],
                ),
              ),
            ):
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 15),
              child:
                ClipRRect(
                  child: Card(
                    child: Container(
                      height: holidaysList.length*120.h,
                      width: MediaQuery.of(context).size.width,
                      //color: Colors.red,
                      child: ListView.builder(
                        itemCount: holidaysList.length,
                        itemBuilder: (context, index){
                          return Column(
                            children: [
                             Padding(
                               padding: const EdgeInsets.all(8.0),
                               child: Row(
                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                 children: [
                                   Container(
                                     //height: 200,
                                     width: 180.w,
                                     //color: Colors.red,
                                     child: Column(
                                       crossAxisAlignment: CrossAxisAlignment.start,
                                       children: [
                                         Text(holyDayName, style: TextStyle(fontSize: 14.sp,fontWeight: FontWeight.w400),),
                                         Container(
                                           decoration: BoxDecoration(
                                             borderRadius: BorderRadius.circular(25.r),
                                             color: hexToColor('#008000').withOpacity(.1)
                                           ),
                                             child: Padding(
                                               padding: const EdgeInsets.all(5.0),
                                               child: Text(holidaysList[index]['Name'], style: TextStyle(color: hexToColor('#008000'),fontSize: 12.sp,),),
                                             )),

                                         SizedBox(height: 10.h,),

                                         Text(totalDays, style: TextStyle(fontSize: 14.sp,fontWeight: FontWeight.w400),),
                                         Text(holidaysList[index]['Day(s)'], style: TextStyle(color: Colors.grey,fontSize: 12.sp),),
                                       ],
                                     ),
                                   ),

                                   Container(
                                     //height: 200,
                                     width: 180.w,
                                     //color: Colors.red,
                                     child: Column(
                                       crossAxisAlignment: CrossAxisAlignment.start,
                                       children: [
                                         Text(fromDate, style: TextStyle(fontSize: 14.sp,fontWeight: FontWeight.w400),),
                                         Text(holidaysList[index]['From Date'], style: TextStyle(color: Colors.grey,fontSize: 12.sp),),

                                         SizedBox(height: 10.h,),

                                         Text(toDate, style: TextStyle(fontSize: 14.sp,fontWeight: FontWeight.w400),),
                                         Text(holidaysList[index]['To Date'], style: TextStyle(color: Colors.grey,fontSize: 12.sp),),
                                       ],
                                     ),
                                   ),
                                 ],
                               ),
                             ),
                              index!= holidaysList.length-1?const Divider(color: Colors.grey, thickness: 1,):const SizedBox()
                            ],
                          );
                        },
                      )
                    ),
                  ),
                )
                // table view
              /*ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: SingleChildScrollView(
                  scrollDirection: Axis.vertical, // Enable vertical scroll
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal, // Enable horizontal scroll
                    child: Table(
                      border: TableBorder.all(),
                      defaultColumnWidth: FixedColumnWidth(120),
                      children: [
                        // Header row
                        TableRow(
                          decoration: BoxDecoration(color: primaryColor1),
                          children: tableHeaders.map((key) {
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                key,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            );
                          }).toList(),
                        ),
                        // Data rows
                        ...holidaysList.map((row) {
                          return TableRow(
                            children: tableHeaders.map((key) {
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  '${row[key]}',
                                  textAlign: TextAlign.center,
                                ),
                              );
                            }).toList(),
                          );
                        }).toList(),
                      ],
                    ),
                  ),
                ),
              ),*/
            ),
          );
        }
        return Utils.appLoaderWithBg(context);
      },
    );
  }
}
