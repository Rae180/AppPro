import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:start/features/MyCompliants/Bloc/bloc/my_complaints_bloc.dart';
import 'package:start/features/MyCompliants/Models/MyComplaints.dart';

class MyComplaintsPage extends StatefulWidget {
  static const String routeName = '/my_complaints';

  const MyComplaintsPage({super.key});

  @override
  State<MyComplaintsPage> createState() => _MyComplaintsPageState();
}

class _MyComplaintsPageState extends State<MyComplaintsPage> {
  @override
  void initState() {
    super.initState();
    // Trigger fetching complaints when page loads
    context.read<MyComplaintsBloc>().add(GetMyComplaintsEvent());
  }

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF1A2B4C); // الأزرق الغامق
    const accent = Color(0xFF4FD1C5); // التركوازي
    const background = Color(0xFFF7F9FA);

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: primary,
        title: const Text(
          "My Complaints",
          style: TextStyle(fontFamily: "Cairo"),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: BlocBuilder<MyComplaintsBloc, MyComplaintsState>(
          builder: (context, state) {
            if (state is MyComplaintsLoading) {
              return const Center(
                child: CircularProgressIndicator(color: primary),
              );
            } else if (state is MyComplaintsError) {
              return Center(
                child: Text(
                  state.message,
                  style: const TextStyle(
                    color: Colors.red,
                    fontFamily: "Cairo",
                  ),
                ),
              );
            } else if (state is MyComplaintsSuccess) {
              final complaints = state.complaints;
              if (complaints.isEmpty) {
                return const Center(
                  child: Text(
                    "No complaints found.",
                    style: TextStyle(
                      fontFamily: "Cairo",
                      fontSize: 16,
                      color: Colors.black54,
                    ),
                  ),
                );
              }
              return ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: complaints.length,
                itemBuilder: (context, index) {
                  final complaint = complaints[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 2,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      leading: Icon(Icons.assignment, color: accent),
                      title: Text(
                        complaint.description ?? "No description",
                        style: const TextStyle(
                          fontFamily: "Cairo",
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Ref: ${complaint.referenceNumber ?? "-"}",
                            style: const TextStyle(
                              fontFamily: "Cairo",
                              fontSize: 14,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            "Status: ${complaint.status ?? "-"}",
                            style: const TextStyle(
                              fontFamily: "Cairo",
                              fontSize: 14,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            "Department: ${complaint.department ?? "-"}",
                            style: const TextStyle(
                              fontFamily: "Cairo",
                              fontSize: 14,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            "Created: ${complaint.createdAt ?? "-"}",
                            style: const TextStyle(
                              fontFamily: "Cairo",
                              fontSize: 14,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "Complaint ${complaint.referenceNumber} tapped",
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
