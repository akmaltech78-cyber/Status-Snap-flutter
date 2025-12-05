import 'dart:io';
import 'package:flutter/material.dart';
import 'package:statussnap/core/services/permission_service.dart';
import 'package:statussnap/core/services/status_service.dart';
import 'package:statussnap/features/gallery/gallery_screen.dart';
import 'package:statussnap/features/settings/settings_screen.dart';
import 'package:statussnap/features/home/widgets/image_status_tab.dart';
import 'package:statussnap/features/home/widgets/video_status_tab.dart';
import 'package:statussnap/shared/widgets/shimmer_grid.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  final PermissionService _permissionService = PermissionService();
  final StatusService _statusService = StatusService();
  List<File> _statuses = [];
  bool _isLoading = true;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _checkPermissionAndFetchStatuses();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _checkPermissionAndFetchStatuses() async {
    final hasPermission = await _permissionService.requestStoragePermission();
    if (hasPermission) {
      _fetchStatuses();
    }
  }

  Future<void> _fetchStatuses() async {
    final statuses = await _statusService.getStatuses();
    setState(() {
      _statuses = statuses;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/textures/noise_texture.png'),
            fit: BoxFit.cover,
            opacity: 0.05,
          ),
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            title: const Text('StatusSnap'),
            actions: [
              IconButton(
                icon: const Icon(Icons.photo_library),
                tooltip: 'Open Gallery',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const GalleryScreen()),
                  );
                },
              ),
              IconButton(
                icon: const Icon(Icons.settings),
                tooltip: 'Open Settings',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SettingsScreen()),
                  );
                },
              ),
            ],
            bottom: TabBar(
              controller: _tabController,
              tabs: const [
                Tab(text: 'Images'),
                Tab(text: 'Videos'),
              ],
            ),
          ),
          body: _isLoading
              ? const ShimmerGrid()
              : TabBarView(
                  controller: _tabController,
                  children: [
                    ImageStatusTab(statuses: _statuses),
                    VideoStatusTab(statuses: _statuses),
                  ],
                ),
        ),
      ),
    );
  }
}
