import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:swc/bloc/leaveBloc/leaveBloc.dart';
import 'package:swc/const%20/strings.dart';
import 'package:swc/data_model/leave_model/employee_leave_balance_data_model.dart';
import 'package:swc/utils/utils.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../utils/color.dart';


/*class LeaveBalance extends StatefulWidget {
  const LeaveBalance({super.key});

  @override
  State<LeaveBalance> createState() => _LeaveBalanceState();
}

class _LeaveBalanceState extends State<LeaveBalance> {

  final List<ChartData> chartData = [
    ChartData('Flutter', 40, Colors.blue),
    ChartData('React', 30, Colors.green),
    ChartData('Angular', 20, Colors.red),
    ChartData('Vue', 10, Colors.orange),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Custom Doughnut Chart")),
      body: Center(
        child: SfCircularChart(
          title: ChartTitle(text: 'Market Share'),
          legend: Legend(isVisible: true, position: LegendPosition.bottom),
          series: <CircularSeries>[
            DoughnutSeries<ChartData, String>(
              dataSource: chartData,
              xValueMapper: (ChartData data, _) => data.category,
              yValueMapper: (ChartData data, _) => data.value,
              pointColorMapper: (ChartData data, _) => data.color,
              dataLabelSettings: DataLabelSettings(isVisible: true),
              radius: '80%',
              innerRadius: '60%', // Adjust the inner hole size
            ),
          ],
        ),
      ),
    );
  }
}

class ChartData {
  final String category;
  final double value;
  final Color color;
  ChartData(this.category, this.value, this.color);
}*/

class LeaveBalance extends StatefulWidget {
  const LeaveBalance({super.key});

  @override
  State<LeaveBalance> createState() => _LeaveBalanceState();
}

class _LeaveBalanceState extends State<LeaveBalance> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LeaveBloc, LeaveState>(
        listener: (context,state){

        },
      builder: (context, state){
          if(state is LeaveBalanceDataState){
            List<Color> colors=[Colors.red,Colors.green,Colors.yellow,Colors.blue,Colors.orange,Colors.purple];
            Color getColor(int index){
              return colors[index];
            }

            Color hexToColor(String hex) {
              hex = hex.replaceAll("#", ""); // Remove # if present

              if (hex.length == 6) {
                hex = "FF$hex"; // Add Alpha if missing (default: fully opaque)
              }

              return Color(int.parse("0x$hex")); // Convert to Color
            }
            List<Data> leaveBalanceData=state.employeeLeaveBalanceData!.data!;
            final List<LeaveBalanceData> balanceData=[];
            double totalLeaveBalance=0;
            for(int i=0; i<leaveBalanceData.length;i++){
              totalLeaveBalance += leaveBalanceData[i].leaveInHand!;
              balanceData.add(LeaveBalanceData(leaveBalanceData[i].leaveTypeName!, leaveBalanceData[i].leaveInHand!.toDouble(), hexToColor(leaveBalanceData[i].colorCode!)));
            }
            return Scaffold(
              appBar: AppBar(
                backgroundColor: homeScreenBgColor,
                leading: BackButton(
                  color: Colors.black,
                  onPressed: (){
                    Navigator.pop(context);
                  },
                ),
                title: Text(leaveBalance,style: TextStyle(fontSize: 16.sp,fontWeight: FontWeight.w600),),
              ),
              body: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
                  child: Column(
                    children: [

                      //pie chart
                      Container(
                        //color: Colors.red,
                        height: 350.h,
                        child: Card(
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              SfCircularChart(
                                //title: ChartTitle(text: 'Employee Leave Balance'),
                                legend: Legend(isVisible: true, position: LegendPosition.bottom),
                                series: <CircularSeries>[
                                  DoughnutSeries<LeaveBalanceData, String>(
                                    dataSource: balanceData,
                                    xValueMapper: (LeaveBalanceData data, _) => data.leaveType,
                                    yValueMapper: (LeaveBalanceData data, _) => data.balance,
                                    pointColorMapper: (LeaveBalanceData data, _) => data.color,
                                    dataLabelSettings: DataLabelSettings(isVisible: true,alignment: ChartAlignment.center),
                                    radius: '95%',
                                    innerRadius: '40%', // Adjust the inner hole size
                                  ),
                                ],
                              ),

                              //center text
                              Positioned(
                                top: 130.h,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  //mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      "Total",
                                      style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold,color: Colors.grey),
                                    ),
                                    Text('$totalLeaveBalance', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: Colors.black),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: 20.h,),

                      //list tiles
                      SizedBox(
                        height: balanceData.length*70.h,
                        child: ListView.builder(
                          itemCount: balanceData.length,
                          itemBuilder: (context, index){
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 2),
                              child: Card(
                                child: ListTile(
                                  dense: true,
                                  horizontalTitleGap: 2.w,
                                  leading: CircleAvatar(radius: 5,backgroundColor: balanceData[index].color,),
                                  title: Text(balanceData[index].leaveType.toString(),style: TextStyle(),),
                                  trailing: Text(balanceData[index].balance.toString(),style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16.sp),),
                                ),
                              ),
                            );
                          },
                        ),
                      )
                    ],
                  ),
                ),
              ),
            );
          }
          return Utils.appLoaderWithBg(context);
      },
    );
  }
}

class LeaveBalanceData{
  final String leaveType;
  final double balance ;
  final Color color;
  LeaveBalanceData(this.leaveType, this.balance, this.color);
}

