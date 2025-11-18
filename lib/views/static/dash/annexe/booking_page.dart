import 'package:flutter/material.dart';
import 'package:villaverse/views/static/dash/annexe/book/booking_active.dart';
import 'package:villaverse/views/static/dash/annexe/book/booking_completed.dart';
import 'package:villaverse/views/static/message/message_active.dart';
import 'package:villaverse/views/static/message/message_completed.dart';

class BookingPage extends StatelessWidget {
  const BookingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text("My Bookings"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: DefaultTabController(
          length: 2,
          initialIndex: 0,
          child: Column(
            children: [
              const TabBar(
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: Colors.blue,
                indicatorColor: Colors.blue,
                unselectedLabelColor: Colors.black,
                labelStyle: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
                tabs: [
                  Tab(text: 'Actives'),
                  Tab(text: 'Completed'),
                ],
              ),
              Expanded(
                child: TabBarView(
                  children: [BookingActive(), BookingCompleted()],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
