import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:start/features/ComplaintForm/Bloc/bloc/complaint_form_bloc.dart';
import 'package:start/features/HomePage/Models/ComplaintTypes.dart';

class ComplaintFormPage extends StatefulWidget {
  static const String routeName = '/complaint_form';
  final ComplaintTypes1? type;

  const ComplaintFormPage({super.key, this.type});

  @override
  State<ComplaintFormPage> createState() => _ComplaintFormPageState();
}

class _ComplaintFormPageState extends State<ComplaintFormPage> {
  final departmentController = TextEditingController();
  final descriptionController = TextEditingController();
  final locationController = TextEditingController();
  final latitudeController = TextEditingController();
  final longitudeController = TextEditingController();

  @override
  void dispose() {
    departmentController.dispose();
    descriptionController.dispose();
    locationController.dispose();
    latitudeController.dispose();
    longitudeController.dispose();
    super.dispose();
  }

  /// Get current location using Geolocator
  Future<void> _getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Location services are disabled")),
      );
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Location permission denied")),
        );
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Location permission permanently denied")),
      );
      return;
    }

    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    LatLng latLng = LatLng(position.latitude, position.longitude);

    latitudeController.text = latLng.latitude.toString();
    longitudeController.text = latLng.longitude.toString();
  }

  void _submitComplaint() {
    final dept = departmentController.text.trim();
    final desc = descriptionController.text.trim();
    final loc = locationController.text.trim();
    final lat = latitudeController.text.trim();
    final lng = longitudeController.text.trim();

    if (desc.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Description is required")),
      );
      return;
    }

    context.read<ComplaintFormBloc>().add(
          SubmitComplaintEvent(
            complaintTypeCode: widget.type!.code ?? "",
            description: desc,
            department: dept.isEmpty ? null : dept,
            locationAddress: loc.isEmpty ? null : loc,
            latitude: lat.isEmpty ? null : double.tryParse(lat),
            longitude: lng.isEmpty ? null : double.tryParse(lng),
            attachments: <File>[], // integrate file picker later
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF1A2B4C);
    const accent = Color(0xFF4FD1C5);
    const background = Color(0xFFF7F9FA);

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: BlocConsumer<ComplaintFormBloc, ComplaintFormState>(
          listener: (context, state) {
            if (state is ComplaintFormSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Ref: ${state.referenceNumber}")),
              );
              Navigator.pop(context);
            }
            if (state is ComplaintFormError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
          },
          builder: (context, state) {
            final submitting = state is ComplaintFormLoading;

            return Center(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 10),

                    // Logo Header Circle
                    Container(
                      height: 95,
                      width: 95,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: accent.withOpacity(0.15),
                        shape: BoxShape.circle,
                      ),
                      child: Image.asset(
                        "assets/AppLogo-removebg-preview.png",
                        color: primary,
                      ),
                    ),

                    const SizedBox(height: 30),

                    Text(
                      "Submit Complaint",
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: primary,
                        fontFamily: "Cairo",
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Fill out the form below to submit a complaint about ${widget.type!.nameAr}.",
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                        fontFamily: "Cairo",
                      ),
                    ),

                    const SizedBox(height: 40),

                    _buildInput(
                      controller: departmentController,
                      label: "Department",
                      icon: Icons.apartment_outlined,
                    ),
                    const SizedBox(height: 20),

                    _buildInput(
                      controller: descriptionController,
                      label: "Description",
                      icon: Icons.description_outlined,
                      maxLines: 3,
                    ),
                    const SizedBox(height: 20),

                    _buildInput(
                      controller: locationController,
                      label: "Location Address",
                      icon: Icons.location_on_outlined,
                    ),
                    const SizedBox(height: 20),

                    Row(
                      children: [
                        Expanded(
                          child: _buildInput(
                            controller: latitudeController,
                            label: "Latitude",
                            icon: Icons.my_location_outlined,
                            keyboardType: TextInputType.number,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildInput(
                            controller: longitudeController,
                            label: "Longitude",
                            icon: Icons.my_location_outlined,
                            keyboardType: TextInputType.number,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        onPressed: _getCurrentLocation,
                        icon: const Icon(Icons.gps_fixed, color: primary),
                        label: const Text(
                          "Use Current Location",
                          style: TextStyle(
                            color: primary,
                            fontFamily: "Cairo",
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: submitting ? null : _submitComplaint,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primary,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: submitting
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              )
                            : const Text(
                                "Submit Complaint",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: "Cairo",
                                ),
                              ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Text(
                        "Cancel and go back",
                        style: TextStyle(
                          color: primary,
                          fontFamily: "Cairo",
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildInput({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    const primary = Color(0xFF1A2B4C);

    return TextField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      style: const TextStyle(fontFamily: "Cairo", color: Colors.black),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(
          color: primary,
          fontFamily: "Cairo",
        ),
        prefixIcon: Icon(icon, color: primary),
        filled: true,
        fillColor: Colors.white,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: primary.withOpacity(.20)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: primary.withOpacity(.20)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: primary, width: 1.3),
        ),
      ),
    );
  }
}
