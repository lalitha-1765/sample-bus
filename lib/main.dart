import 'package:flutter/material.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'bus booking app',
      home: BookingPage(),
    );
  }
  
}

class  BookingPage extends StatefulWidget {
  BookingPage({super.key});
  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  
  List<int> selectedSeats = [];
  int seatPrice = 6000;

   void toggleSeat(int seatNumber) {
    setState(() {
      if(selectedSeats.contains(seatNumber)) {
        selectedSeats.remove(seatNumber);
      }
      else {
        selectedSeats.add(seatNumber);
      }
    });
  }

  Widget seats(int seatNumber) {
    bool isSelected = selectedSeats.contains(seatNumber);
    return GestureDetector(
      onTap: () {
        toggleSeat(seatNumber);
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black),
          color : isSelected ? Colors.yellow : Colors.white
        ),
        height: 50,
        width: 50,
        
        child: Center(child: Text('$seatNumber')),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('Select Seats')),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                seats(1), seats(2)
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                seats(3), seats(4)
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                seats(5),seats(6)
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                seats(7), seats(8)
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                seats(9), seats(10)
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                seats(11), seats(12)
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                seats(13), seats(14)
              ],
            ),
            Text('Selected Seats : ${selectedSeats.length}'),
            Text('Total Amount : ${selectedSeats.length * seatPrice}'),
            ElevatedButton(
              onPressed: selectedSeats.length == 0 ? null : () {},
              child: Text('continue')
            ),
          ],
        ),
      ),
    );
  }
}