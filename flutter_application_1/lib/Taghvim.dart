import 'package:flutter/material.dart';
import 'package:persian_datetime_picker/persian_datetime_picker.dart';
import 'package:shamsi_date/shamsi_date.dart' hide Jalali;

class FinalPicker extends StatefulWidget {
  const FinalPicker({super.key});
  @override
  State<FinalPicker> createState() => _FinalPickerState();
}

class _FinalPickerState extends State<FinalPicker> {
  String selectedDate = "Data Picker";
  String selectedTime = "Time Picker";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Persian TimeData Picker")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              onPressed: () async {
                Jalali? p = await showPersianDatePicker(
                  context: context,
                  initialDate: Jalali.now(),
                  firstDate: Jalali(1300),
                  lastDate: Jalali(1500),
                );
                if (p != null) {
                  setState(() {
                    selectedDate =
                        "${p.formatter.wN}، ${p.formatter.d} ${p.formatter.mN} ${p.formatter.yyyy}";
                  });
                }
              },
              icon: const Icon(Icons.calendar_today),
              label: const Text(" Choose Data", style: TextStyle(fontSize: 18)),
            ),

            const SizedBox(height: 30),

            ElevatedButton.icon(
              onPressed: () async {
                TimeOfDay? t = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );
                if (t != null) {
                  String period = t.period == DayPeriod.am ? "ق.ظ" : "ب.ظ";
                  String hour = t.hourOfPeriod == 0
                      ? "۱۲"
                      : t.hourOfPeriod.toString();
                  String minute = t.minute.toString().padLeft(2, '۰');
                  setState(() {
                    selectedTime = "$hour:$minute $period";
                  });
                }
              },
              icon: const Icon(Icons.access_time),
              label: const Text(" Choose Time", style: TextStyle(fontSize: 18)),
            ),

            const SizedBox(height: 60),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Column(
                children: [
                  Text(
                    selectedDate,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                    textDirection: TextDirection.rtl,
                  ),
                  const SizedBox(height: 16),
                  const SizedBox(height: 16),
                  Text(
                    selectedTime,
                    style: const TextStyle(
                      fontSize: 28,
                      color: Colors.blueAccent,
                      fontWeight: FontWeight.bold,
                    ),
                    textDirection: TextDirection.rtl,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
