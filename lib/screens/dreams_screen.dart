import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class DreamsScreen extends StatefulWidget {
  const DreamsScreen({super.key});

  @override
  State<DreamsScreen> createState() => _DreamsScreenState();
}

class _DreamsScreenState extends State<DreamsScreen> {
  final TextEditingController _dreamController = TextEditingController();
  DateTime? _selectedDate;

 Future<void> _saveDream() async {
  final email = FirebaseAuth.instance.currentUser!.email;
  if (email == null || _selectedDate == null || _dreamController.text.trim().isEmpty) return;

  await FirebaseFirestore.instance.collection('dreams').add({
    'dream': _dreamController.text.trim(),
    'targetDate': _selectedDate,
    'timestamp': Timestamp.now(),
    'user': email, // ✅ Use the local 'email' variable
  });

  _dreamController.clear();
  setState(() => _selectedDate = null);
}


  Future<void> _deleteDream(String docId) async {
    await FirebaseFirestore.instance.collection('dreams').doc(docId).delete();
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return const Center(child: Text("Not signed in"));

    return Scaffold(
      appBar: AppBar(title: const Text("🌈 Dream Board")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  controller: _dreamController,
                  decoration: const InputDecoration(
                    labelText: 'What is your dream?',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: Text(_selectedDate == null
                          ? "📅 No date selected"
                          : "Target: ${_selectedDate!.toLocal().toString().split(' ')[0]}"),
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        final date = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime.now(),
                          lastDate: DateTime(2100),
                        );
                        if (date != null) {
                          setState(() => _selectedDate = date);
                        }
                      },
                      child: const Text("Select Date"),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: _saveDream,
                      child: const Text("Save Dream"),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Divider(),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('dreams')
                  .where('user', isEqualTo: user.email) // ✅ Email used to filter user data
                  .orderBy('timestamp', descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(child: Text("Error: ${snapshot.error}"));
                }

                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(child: Text("No dreams added yet."));
                }

                final docs = snapshot.data!.docs;
                return ListView.builder(
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final data = docs[index];
                    final dream = data['dream'];
                    final targetDate = (data['targetDate'] as Timestamp).toDate();
                    return ListTile(
                      title: Text(dream),
                      subtitle: Text("Target: ${targetDate.toLocal().toString().split(' ')[0]}"),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => _deleteDream(data.id),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
