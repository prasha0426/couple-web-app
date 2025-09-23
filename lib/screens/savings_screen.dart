import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SavingsScreen extends StatefulWidget {
  const SavingsScreen({super.key});

  @override
  State<SavingsScreen> createState() => _SavingsScreenState();
}

class _SavingsScreenState extends State<SavingsScreen> {
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();
  bool _isAdding = true;

 Future<void> _addTransaction() async {
  final email = FirebaseAuth.instance.currentUser!.email;
  if (email == null) return;

  final amount = double.tryParse(_amountController.text.trim());
  final note = _noteController.text.trim();
  if (amount == null || note.isEmpty) return;

  final signedAmount = _isAdding ? amount : -amount;

  await FirebaseFirestore.instance.collection('savings').add({
    'amount': signedAmount,
    'note': note,
    'timestamp': Timestamp.now(),
    'user': email, // ✅ Use the local 'email' variable
  });

  _amountController.clear();
  _noteController.clear();
}


  Future<void> _deleteTransaction(String docId) async {
    await FirebaseFirestore.instance.collection('savings').doc(docId).delete();
  }

  @override
  Widget build(BuildContext context) {
    final userEmail = FirebaseAuth.instance.currentUser?.email;
    if (userEmail == null) return const Center(child: Text("Not signed in"));

    return Scaffold(
      appBar: AppBar(title: const Text("💰 Savings Tracker")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _amountController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Amount'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _noteController,
                        decoration: const InputDecoration(labelText: 'Note'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    DropdownButton<bool>(
                      value: _isAdding,
                      items: const [
                        DropdownMenuItem(value: true, child: Text("Add")),
                        DropdownMenuItem(value: false, child: Text("Remove")),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => _isAdding = value);
                        }
                      },
                    ),
                    ElevatedButton(
                      onPressed: _addTransaction,
                      child: const Text("Save"),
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
                  .collection('savings')
                  .where('user', isEqualTo: userEmail)
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final docs = snapshot.data!.docs;
                docs.sort((a, b) => (b['timestamp'] as Timestamp)
                    .compareTo(a['timestamp'] as Timestamp));

                double total = 0;
                for (var doc in docs) {
                  total += (doc['amount'] as num).toDouble();
                }

                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Text(
                        "💵 Total Funds: ₹${total.toStringAsFixed(2)}",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: docs.length,
                        itemBuilder: (context, index) {
                          final data = docs[index];
                          final amount = (data['amount'] as num).toDouble();
                          final note = data['note'];
                          final time = (data['timestamp'] as Timestamp).toDate();

                          return ListTile(
                            title: Text("₹${amount.toStringAsFixed(2)} - $note"),
                            subtitle: Text(time.toLocal().toString()),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () => _deleteTransaction(data.id),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
