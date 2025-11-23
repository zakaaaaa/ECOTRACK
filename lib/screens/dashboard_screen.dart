import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'dart:math';
import '../utils/constants.dart';
import '../providers/user_provider.dart';
import '../models/vehicle_model.dart';
import '../services/carbon_calculator.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<UserProvider>(context, listen: false).loadUserData();
    });
  }

  void _showCarbonCalculator() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => const CarbonCalculatorSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.calculate_outlined),
            onPressed: _showCarbonCalculator,
            tooltip: 'Kalkulator CO₂',
          ),
        ],
      ),
      body: Consumer<UserProvider>(
        builder: (context, userProvider, child) {
          final user = userProvider.currentUser;
          final vehicle = userProvider.currentVehicle;
          
          if (user == null) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppConstants.paddingMedium),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome Card
                _buildWelcomeCard(user.name, user.points, user.badge),
                
                const SizedBox(height: 16),
                
                // CO₂ Footprint Card
                if (vehicle != null) _buildCO2Card(vehicle),
                
                if (vehicle == null) _buildAddVehicleCard(),
                
                const SizedBox(height: 16),
                
                // Plastic Usage Card
                _buildPlasticCard(userProvider.weeklyPlasticCount),
                
                const SizedBox(height: 16),
                
                // Quick Actions
                _buildQuickActions(),
                
                const SizedBox(height: 16),
                
                // Weekly Chart
                _buildWeeklyChart(vehicle),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildWelcomeCard(String name, int points, String badge) {
    return Card(
      elevation: 4,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppConstants.primaryGreen, AppConstants.darkGreen],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Halo, $name! 👋',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              AppConstants.motivationalMessages[
                  Random().nextInt(AppConstants.motivationalMessages.length)],
              style: const TextStyle(
                fontSize: 14,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStatItem('Poin', points.toString(), Icons.stars),
                _buildStatItem('Badge', badge, Icons.emoji_events),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 24),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.white70,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCO2Card(VehicleModel vehicle) {
    final treeEquivalence = vehicle.getTreeEquivalence();
    final impactMessage = CarbonCalculator.getImpactMessage(vehicle.weeklyCO2);
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Jejak Karbon Mingguan',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.edit_outlined),
                  onPressed: _showCarbonCalculator,
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            // CO₂ Display
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppConstants.lightGreen,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.cloud_outlined,
                    size: 40,
                    color: AppConstants.primaryGreen,
                  ),
                  const SizedBox(width: 12),
                  Column(
                    children: [
                      Text(
                        '${vehicle.weeklyCO2.toStringAsFixed(1)} kg',
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: AppConstants.primaryGreen,
                        ),
                      ),
                      const Text(
                        'CO₂ per minggu',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppConstants.textLight,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Tree Equivalence
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppConstants.lightBlue,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.park, color: AppConstants.accentBlue),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Setara dengan menanam ${treeEquivalence.toStringAsFixed(1)} pohon selama 1 minggu',
                      style: const TextStyle(fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 12),
            
            // Impact Message
            Text(
              impactMessage,
              style: TextStyle(
                fontSize: 14,
                color: vehicle.weeklyCO2 > 50 
                    ? AppConstants.errorRed 
                    : AppConstants.primaryGreen,
                fontWeight: FontWeight.w500,
              ),
            ),
            
            const SizedBox(height: 8),
            
            // Vehicle Info
            Text(
              '${vehicle.type} • ${vehicle.weeklyDistance.toStringAsFixed(0)} km/minggu',
              style: const TextStyle(
                fontSize: 12,
                color: AppConstants.textLight,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddVehicleCard() {
    return Card(
      child: InkWell(
        onTap: _showCarbonCalculator,
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.paddingLarge),
          child: Column(
            children: [
              const Icon(
                Icons.directions_car_outlined,
                size: 48,
                color: AppConstants.textLight,
              ),
              const SizedBox(height: 12),
              const Text(
                'Hitung Jejak Karbon Anda',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Ketuk untuk menambahkan data kendaraan',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: AppConstants.textLight,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlasticCard(int plasticCount) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Sampah Plastik Mingguan',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppConstants.lightBlue,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.delete_outline,
                    size: 40,
                    color: AppConstants.accentBlue,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$plasticCount item',
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: AppConstants.accentBlue,
                        ),
                      ),
                      const Text(
                        'Plastik sekali pakai',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppConstants.textLight,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Aksi Cepat',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildActionButton(
                'Mulai Misi',
                Icons.task_alt,
                AppConstants.primaryGreen,
                () {},
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildActionButton(
                'Leaderboard',
                Icons.leaderboard,
                AppConstants.accentBlue,
                () {},
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButton(
      String label, IconData icon, Color color, VoidCallback onTap) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Icon(icon, size: 32, color: color),
              const SizedBox(height: 8),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWeeklyChart(VehicleModel? vehicle) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Grafik Mingguan',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 200,
              child: vehicle != null
                  ? _buildBarChart(vehicle.weeklyCO2)
                  : const Center(
                      child: Text(
                        'Tambahkan data kendaraan untuk melihat grafik',
                        style: TextStyle(color: AppConstants.textLight),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBarChart(double currentCO2) {
    final random = Random();
    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: currentCO2 * 1.5,
        barGroups: List.generate(7, (index) {
          final value = index == 6 
              ? currentCO2 
              : currentCO2 * (0.8 + random.nextDouble() * 0.4);
          return BarChartGroupData(
            x: index,
            barRods: [
              BarChartRodData(
                toY: value,
                color: index == 6 
                    ? AppConstants.primaryGreen 
                    : AppConstants.primaryGreen.withOpacity(0.5),
                width: 16,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(4),
                ),
              ),
            ],
          );
        }),
        titlesData: FlTitlesData(
          leftTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                const days = ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'];
                return Text(
                  days[value.toInt()],
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppConstants.textLight,
                  ),
                );
              },
            ),
          ),
        ),
        gridData: const FlGridData(show: false),
        borderData: FlBorderData(show: false),
      ),
    );
  }
}

// Carbon Calculator Bottom Sheet
class CarbonCalculatorSheet extends StatefulWidget {
  const CarbonCalculatorSheet({super.key});

  @override
  State<CarbonCalculatorSheet> createState() => _CarbonCalculatorSheetState();
}

class _CarbonCalculatorSheetState extends State<CarbonCalculatorSheet> {
  final _formKey = GlobalKey<FormState>();
  String _selectedVehicleType = AppConstants.vehicleCarGasoline;
  final _fuelConsumptionController = TextEditingController(text: '10.0');
  final _distanceController = TextEditingController(text: '100');
  double _calculatedCO2 = 0.0;
  bool _isCalculated = false;

  @override
  void dispose() {
    _fuelConsumptionController.dispose();
    _distanceController.dispose();
    super.dispose();
  }

  void _calculate() {
    if (!_formKey.currentState!.validate()) return;

    final fuelType = VehicleModel.getFuelTypeFromVehicleType(_selectedVehicleType);
    final consumption = double.parse(_fuelConsumptionController.text);
    final distance = double.parse(_distanceController.text);

    setState(() {
      _calculatedCO2 = CarbonCalculator.calculateCO2(
        fuelType: fuelType,
        fuelConsumption: consumption,
        distance: distance,
      );
      _isCalculated = true;
    });
  }

  void _saveVehicle() {
    if (!_isCalculated) {
      _calculate();
      return;
    }

    final vehicle = VehicleModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      type: _selectedVehicleType,
      fuelType: VehicleModel.getFuelTypeFromVehicleType(_selectedVehicleType),
      fuelConsumption: double.parse(_fuelConsumptionController.text),
      weeklyDistance: double.parse(_distanceController.text),
      weeklyCO2: _calculatedCO2,
    );

    Provider.of<UserProvider>(context, listen: false).updateVehicle(vehicle);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: AppConstants.paddingLarge,
        right: AppConstants.paddingLarge,
        top: AppConstants.paddingLarge,
        bottom: MediaQuery.of(context).viewInsets.bottom + AppConstants.paddingLarge,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Kalkulator Jejak Karbon',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Hitung emisi CO₂ dari kendaraan Anda',
                style: TextStyle(
                  fontSize: 14,
                  color: AppConstants.textLight,
                ),
              ),
              const SizedBox(height: 24),
              
              // Vehicle Type Dropdown
              DropdownButtonFormField<String>(
                value: _selectedVehicleType,
                decoration: const InputDecoration(
                  labelText: 'Jenis Kendaraan',
                  prefixIcon: Icon(Icons.directions_car),
                ),
                items: const [
                  DropdownMenuItem(
                    value: AppConstants.vehicleCarGasoline,
                    child: Text(AppConstants.vehicleCarGasoline),
                  ),
                  DropdownMenuItem(
                    value: AppConstants.vehicleCarDiesel,
                    child: Text(AppConstants.vehicleCarDiesel),
                  ),
                  DropdownMenuItem(
                    value: AppConstants.vehicleMotorcycleGasoline,
                    child: Text(AppConstants.vehicleMotorcycleGasoline),
                  ),
                  DropdownMenuItem(
                    value: AppConstants.vehicleElectric,
                    child: Text(AppConstants.vehicleElectric),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    _selectedVehicleType = value!;
                    _isCalculated = false;
                  });
                },
              ),
              
              const SizedBox(height: 16),
              
              // Fuel Consumption
              TextFormField(
                controller: _fuelConsumptionController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Konsumsi Bahan Bakar (L/100km)',
                  prefixIcon: Icon(Icons.local_gas_station),
                  suffixText: 'L/100km',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Harus diisi';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Harus berupa angka';
                  }
                  return null;
                },
                onChanged: (_) => setState(() => _isCalculated = false),
              ),
              
              const SizedBox(height: 16),
              
              // Distance
              TextFormField(
                controller: _distanceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Jarak Tempuh per Minggu (km)',
                  prefixIcon: Icon(Icons.route),
                  suffixText: 'km',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Harus diisi';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Harus berupa angka';
                  }
                  return null;
                },
                onChanged: (_) => setState(() => _isCalculated = false),
              ),
              
              const SizedBox(height: 24),
              
              // Calculate Button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _calculate,
                  child: const Text('Hitung CO₂'),
                ),
              ),
              
              if (_isCalculated) ...[
                const SizedBox(height: 24),
                
                // Result Card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppConstants.lightGreen,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Emisi CO₂ Mingguan',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppConstants.textLight,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${_calculatedCO2.toStringAsFixed(1)} kg',
                        style: const TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: AppConstants.primaryGreen,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Setara ${CarbonCalculator.calculateTreeEquivalence(_calculatedCO2).toStringAsFixed(1)} pohon/minggu',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppConstants.textLight,
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // Save Button
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: _saveVehicle,
                    child: const Text('Simpan Data'),
                  ),
                ),
              ],
              
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}