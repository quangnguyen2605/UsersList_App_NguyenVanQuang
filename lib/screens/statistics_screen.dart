import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';
import '../providers/theme_provider.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  final ApiService _apiService = ApiService();
  List<UserModel> _users = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadStatistics();
  }

  Future<void> _loadStatistics() async {
    try {
      final users = await _apiService.fetchUsers();
      setState(() {
        _users = users;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Lỗi tải thống kê: $e')),
        );
      }
    }
  }

  Map<String, int> _getUsersByCity() {
    final Map<String, int> cityStats = {};
    for (var user in _users) {
      cityStats[user.city] = (cityStats[user.city] ?? 0) + 1;
    }
    return cityStats;
  }

  Map<String, int> _getUsersByJob() {
    final Map<String, int> jobStats = {};
    for (var user in _users) {
      jobStats[user.job] = (jobStats[user.job] ?? 0) + 1;
    }
    return jobStats;
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Thống kê'),
          actions: [
            IconButton(
              icon: Icon(themeProvider.isDarkMode ? Icons.light_mode : Icons.dark_mode),
              onPressed: themeProvider.toggleTheme,
              tooltip: 'Chuyển chế độ',
            ),
          ],
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    final cityStats = _getUsersByCity();
    final jobStats = _getUsersByJob();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Thống kê'),
        actions: [
          IconButton(
            icon: Icon(themeProvider.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: themeProvider.toggleTheme,
            tooltip: 'Chuyển chế độ',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tổng quan
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text(
                      'Tổng quan',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildStatCard(
                          'Tổng Users',
                          _users.length.toString(),
                          Icons.people,
                          Colors.blue,
                        ),
                        _buildStatCard(
                          'Thành phố',
                          cityStats.length.toString(),
                          Icons.location_city,
                          Colors.green,
                        ),
                        _buildStatCard(
                          'Nghề nghiệp',
                          jobStats.length.toString(),
                          Icons.work,
                          Colors.orange,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Biểu đồ theo thành phố
            if (cityStats.isNotEmpty)
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text(
                        'Phân bố theo Thành phố',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 200,
                        child: PieChart(
                          PieChartData(
                            sections: _buildCityChartSections(cityStats),
                            sectionsSpace: 2,
                            centerSpaceRadius: 40,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildLegend(cityStats, [
                        Colors.blue, Colors.green, Colors.orange,
                        Colors.red, Colors.purple, Colors.pink
                      ]),
                    ],
                  ),
                ),
              ),

            const SizedBox(height: 24),

            // Biểu đồ theo nghề nghiệp
            if (jobStats.isNotEmpty)
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text(
                        'Phân bố theo Nghề nghiệp',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 200,
                        child: BarChart(
                          BarChartData(
                            barGroups: _buildJobChartGroups(jobStats),
                            borderData: FlBorderData(show: false),
                            gridData: const FlGridData(show: false),
                            titlesData: FlTitlesData(
                              leftTitles: const AxisTitles(
                                sideTitles: SideTitles(showTitles: true, reservedSize: 40),
                              ),
                              bottomTitles: AxisTitles(
                                sideTitles: SideTitles(
                                  showTitles: true,
                                  getTitlesWidget: (value, meta) {
                                    final jobs = jobStats.keys.toList();
                                    if (value.toInt() < jobs.length) {
                                      return Padding(
                                        padding: const EdgeInsets.only(top: 8.0),
                                        child: Text(
                                          jobs[value.toInt()],
                                          style: const TextStyle(fontSize: 10),
                                          textAlign: TextAlign.center,
                                        ),
                                      );
                                    }
                                    return const Text('');
                                  },
                                  reservedSize: 60,
                                ),
                              ),
                              topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                              rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            const SizedBox(height: 24),

            // Danh sách chi tiết
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Chi tiết',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 16),
                    ..._buildDetailsList(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, size: 32, color: color),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        Text(title, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  List<PieChartSectionData> _buildCityChartSections(Map<String, int> cityStats) {
    final colors = [Colors.blue, Colors.green, Colors.orange, Colors.red, Colors.purple, Colors.pink];
    final entries = cityStats.entries.toList();

    return List.generate(entries.length, (index) {
      final entry = entries[index];
      final percentage = (_users.isNotEmpty) ? (entry.value / _users.length) * 100 : 0;

      return PieChartSectionData(
        color: colors[index % colors.length],
        value: entry.value.toDouble(),
        title: '${percentage.toStringAsFixed(1)}%',
        radius: 60,
        titleStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    });
  }

  List<BarChartGroupData> _buildJobChartGroups(Map<String, int> jobStats) {
    final entries = jobStats.entries.toList();
    return List.generate(entries.length, (index) {
      return BarChartGroupData(
        x: index,
        barRods: [
          BarChartRodData(
            toY: entries[index].value.toDouble(),
            color: Colors.blueAccent,
            width: 20,
          ),
        ],
      );
    });
  }

  Widget _buildLegend(Map<String, int> stats, List<Color> colors) {
    final entries = stats.entries.toList();
    return Wrap(
      spacing: 16,
      runSpacing: 8,
      children: List.generate(entries.length, (index) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 12,
              height: 12,
              color: colors[index % colors.length],
            ),
            const SizedBox(width: 4),
            Text('${entries[index].key}: ${entries[index].value}'),
          ],
        );
      }),
    );
  }

  List<Widget> _buildDetailsList() {
    final cityStats = _getUsersByCity();
    final jobStats = _getUsersByJob();

    return [
      const Text('Theo Thành phố:', style: TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      ...cityStats.entries.map((entry) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 2.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(entry.key),
            Text('${entry.value} người'),
          ],
        ),
      )),
      const SizedBox(height: 16),
      const Text('Theo Nghề nghiệp:', style: TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      ...jobStats.entries.map((entry) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 2.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(entry.key),
            Text('${entry.value} người'),
          ],
        ),
      )),
    ];
  }
}
