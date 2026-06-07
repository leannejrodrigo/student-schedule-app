import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:csv/csv.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Schedule',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.red,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFD32F2F),
          foregroundColor: Colors.white,
        ),
        drawerTheme: const DrawerThemeData(
          backgroundColor: Colors.white,
        ),
      ),
      home: const SchedulePage(),
    );
  }
}

// ─── Schedule Page ───────────────────────────────────────────────────────────

class SchedulePage extends StatefulWidget {
  const SchedulePage({super.key});

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  List<List<dynamic>> csvData = [];
  String filterValue = '';

  @override
  void initState() {
    super.initState();
    loadCSV();
  }

  Future<void> loadCSV() async {
    final csvFile = await rootBundle.loadString('assets/schedule.csv');
    final rows = const CsvToListConverter().convert(csvFile, eol: '\n');
    setState(() {
      // skip header row
      csvData = rows.skip(1).toList();
    });
  }

  List<List<dynamic>> get filteredData {
    if (filterValue.isEmpty) return csvData;
    return csvData.where((row) {
      return row.any((cell) =>
          cell.toString().toLowerCase().contains(filterValue.toLowerCase()));
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Schedule'),
      ),
      drawer: const AppDrawer(),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              onChanged: (value) => setState(() => filterValue = value),
              decoration: InputDecoration(
                hintText: 'Search by Course, Instructor, or Classroom',
                hintStyle: const TextStyle(
                    fontSize: 13, color: Colors.grey),
                prefixIcon:
                    const Icon(Icons.search, color: Color(0xFFD32F2F)),
                enabledBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFFD32F2F)),
                ),
                focusedBorder: const UnderlineInputBorder(
                  borderSide:
                      BorderSide(color: Color(0xFFD32F2F), width: 2),
                ),
              ),
            ),
          ),
          // Table
          Expanded(
            child: csvData.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(
                        headingTextStyle: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black87),
                        dataRowMinHeight: 48,
                        dataRowMaxHeight: 64,
                        columns: const [
                          DataColumn(label: Text('Day')),
                          DataColumn(label: Text('Course Name')),
                          DataColumn(label: Text('Course Code')),
                          DataColumn(label: Text('Instructor')),
                          DataColumn(label: Text('Classroom')),
                          DataColumn(label: Text('Timings')),
                        ],
                        rows: List.generate(filteredData.length, (index) {
                          final row = filteredData[index];
                          return DataRow(cells: [
                            DataCell(Text(row[0].toString())),
                            DataCell(Text(row[1].toString())),
                            DataCell(Text(row[2].toString())),
                            DataCell(Text(row[3].toString())),
                            DataCell(Text(row[4].toString())),
                            DataCell(Text(row[5].toString())),
                          ]);
                        }),
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

// ─── Navigation Drawer ────────────────────────────────────────────────────────

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            color: const Color(0xFFD32F2F),
            padding: const EdgeInsets.fromLTRB(16, 60, 16, 24),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: Colors.red.shade800,
                ),
                const SizedBox(width: 16),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Student',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold)),
                    Text('name@students.com',
                        style:
                            TextStyle(color: Colors.white70, fontSize: 13)),
                  ],
                ),
              ],
            ),
          ),
          // Menu items
          ListTile(
            leading:
                const Icon(Icons.calendar_month_rounded, color: Colors.grey),
            title: const Text('My Schedule'),
            onTap: () {
              Navigator.of(context).pop();
            },
          ),
          ListTile(
            leading:
                const Icon(Icons.note_add_sharp, color: Colors.grey),
            title: const Text('Add Notes'),
            onTap: () {
              Navigator.of(context).pop();
              Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const AddNotesPage()));
            },
          ),
          ListTile(
            leading:
                const Icon(Icons.add_alarm_rounded, color: Colors.grey),
            title: const Text('Add Reminders'),
            onTap: () {
              Navigator.of(context).pop();
              Navigator.of(context).push(MaterialPageRoute(
                  builder: (_) => const AddRemindersPage()));
            },
          ),
        ],
      ),
    );
  }
}

// ─── Add Notes Page ───────────────────────────────────────────────────────────

class AddNotesPage extends StatefulWidget {
  const AddNotesPage({super.key});

  @override
  State<AddNotesPage> createState() => _AddNotesPageState();
}

class _AddNotesPageState extends State<AddNotesPage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();
  final List<Map<String, String>> _notes = [];

  void _addNote() {
    if (_titleController.text.isNotEmpty && _noteController.text.isNotEmpty) {
      setState(() {
        _notes.add({
          'title': _titleController.text,
          'note': _noteController.text,
        });
        _titleController.clear();
        _noteController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Notes')),
      drawer: const AppDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _noteController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Note',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD32F2F)),
                onPressed: _addNote,
                child: const Text('Save Note',
                    style: TextStyle(color: Colors.white)),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _notes.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      title: Text(_notes[index]['title']!,
                          style:
                              const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text(_notes[index]['note']!),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Add Reminders Page ───────────────────────────────────────────────────────

class AddRemindersPage extends StatefulWidget {
  const AddRemindersPage({super.key});

  @override
  State<AddRemindersPage> createState() => _AddRemindersPageState();
}

class _AddRemindersPageState extends State<AddRemindersPage> {
  final TextEditingController _reminderController = TextEditingController();
  TimeOfDay _selectedTime = TimeOfDay.now();
  final List<Map<String, String>> _reminders = [];

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
        context: context, initialTime: _selectedTime);
    if (picked != null) setState(() => _selectedTime = picked);
  }

  void _addReminder() {
    if (_reminderController.text.isNotEmpty) {
      setState(() {
        _reminders.add({
          'title': _reminderController.text,
          'time': _selectedTime.format(context),
        });
        _reminderController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Reminders')),
      drawer: const AppDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _reminderController,
              decoration: const InputDecoration(
                labelText: 'Reminder',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Text('Time: ${_selectedTime.format(context)}',
                    style: const TextStyle(fontSize: 16)),
                const Spacer(),
                TextButton.icon(
                  onPressed: _pickTime,
                  icon: const Icon(Icons.access_time,
                      color: Color(0xFFD32F2F)),
                  label: const Text('Pick Time',
                      style: TextStyle(color: Color(0xFFD32F2F))),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD32F2F)),
                onPressed: _addReminder,
                child: const Text('Save Reminder',
                    style: TextStyle(color: Colors.white)),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _reminders.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      leading: const Icon(Icons.alarm,
                          color: Color(0xFFD32F2F)),
                      title: Text(_reminders[index]['title']!),
                      trailing: Text(_reminders[index]['time']!,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold)),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
