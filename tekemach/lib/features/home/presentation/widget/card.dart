import 'package:flutter/material.dart';
import 'package:abushakir/abushakir.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomCard extends StatelessWidget {
  const CustomCard({super.key});

  @override
  Widget build(BuildContext context) {
    EtDatetime now = EtDatetime.now();
    ETC ethiopianCalendar = ETC(
      year: now.date['year'] ?? 2023,
      month: now.date['month'] ?? 1,
      day: now.date['day'] ?? 1,
    );
    final List<dynamic> day = ethiopianCalendar
        .monthDays(weekDayName: true)
        .toList()[0];
    print(now.day);
    return Container(
      width: 340.w,
      height: 120.h,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF2193b0), Color(0xFF6dd5ed)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.2),
            blurRadius: 12.r,
            offset: Offset(0, 1.h),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(8.w),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: 28.r,
                          backgroundColor: Colors.white,
                          child: Icon(
                            Icons.person,
                            size: 36.sp,
                            color: Color(0xFF2193b0),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Full Name',
                            style: TextStyle(
                              fontSize: 22.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 1.1,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'Total Balance',
                          style: TextStyle(
                            fontSize: 15.sp,
                            color: Colors.white70,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          '\$12,345.67',
                          style: TextStyle(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            Positioned(
              right: 30,
              bottom: 0,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.edit, color: Color(0xFF2193b0)),
                    label: Text(
                      'Edit',
                      style: TextStyle(color: Color(0xFF2193b0)),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      elevation: 2,
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        // vertical: 8.h,
                      ),
                    ),
                  ),
                  SizedBox(width: 10.h),
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.history, color: Color(0xFF2193b0)),
                    label: Text(
                      'History',
                      style: TextStyle(color: Color(0xFF2193b0)),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      elevation: 2,
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 8.h,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 65.h,
              left: 0,
              child: Text(
                'Roll No: 001', // Replace with dynamic value as needed
                style: TextStyle(
                  fontSize: 13.sp,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
