import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:start/core/utils/services/shared_preferences.dart';
import 'package:start/features/ComplaintForm/view/Screens/ComplaintFormPage.dart';
import 'package:start/features/HomePage/Bloc/bloc/home_page_bloc.dart';
import 'package:start/features/HomePage/Models/ComplaintTypes.dart';
import 'package:start/features/Auth/view/Screens/LoginPage.dart';
import 'package:start/features/MyCompliants/view/Screens/MyCompliantsPage.dart'; // adjust path to your login page

class HomePage extends StatefulWidget {
  static const String routeName = '/home';

  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<HomePageBloc>().add(GetComplaintTypesEvent());
  }

  void _logout() async {
    // Destroy token
    await PreferenceUtils.clearAll();

    // Navigate to login page and clear navigation stack
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF1A2B4C);
    const accent = Color(0xFF4FD1C5);
    const background = Color(0xFFF7F9FA);

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: primary,
        title: const Text(
          "Homepage",
          style: TextStyle(fontFamily: "Cairo"),
        ),
        centerTitle: true,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: primary),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Menu",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontFamily: "Cairo",
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.list_alt, color: primary),
              title: const Text(
                "My Complaints",
                style: TextStyle(fontFamily: "Cairo"),
              ),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const MyComplaintsPage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout, color: primary),
              title: const Text(
                "Logout",
                style: TextStyle(fontFamily: "Cairo"),
              ),
              onTap: _logout,
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: BlocBuilder<HomePageBloc, HomePageState>(
          builder: (context, state) {
            if (state is HomePageLoading) {
              return const Center(
                child: CircularProgressIndicator(color: primary),
              );
            } else if (state is HomePageError) {
              return Center(
                child: Text(
                  state.message,
                  style: const TextStyle(
                    color: Colors.red,
                    fontFamily: "Cairo",
                  ),
                ),
              );
            } else if (state is HomePageSuccess) {
              final List<ComplaintTypes1> complaintTypes = state.complaintTypes;
              return ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: complaintTypes.length,
                itemBuilder: (context, index) {
                  final type = complaintTypes[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 2,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      leading: Icon(Icons.report_problem, color: accent),
                      title: Text(
                        type.nameAr ?? "Unknown",
                        style: const TextStyle(
                          fontFamily: "Cairo",
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        type.relatedDepartment ?? "",
                        style: const TextStyle(
                          fontFamily: "Cairo",
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                      onTap: () {
                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) =>
                                ComplaintFormPage(type: type)));

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Selected: ${type.nameAr}"),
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
