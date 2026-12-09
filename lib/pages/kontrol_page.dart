import 'package:flutter/material.dart';
import '../components/components.dart';

class KontrolPage extends StatefulWidget {
  const KontrolPage({super.key});

  @override
  State<KontrolPage> createState() => _KontrolPageState();
}

class _KontrolPageState extends State<KontrolPage> {
  static const String _modeOtomatis = 'otomatis';
  static const String _modeManual = 'manual';
  static const String _modeHemat = 'hemat';

  String _mode = _modeOtomatis;

  final List<bool> _pumps = [true, true, false];

  String get _modeLabel {
    switch (_mode) {
      case _modeManual:
        return 'Manual';
      case _modeHemat:
        return 'Hemat Air';
      default:
        return 'Otomatis';
    }
  }

  int get _activeCount => _pumps.where((pump) => pump).length;

  void _setPump(int index, bool value) {
    setState(() => _pumps[index] = value);
  }

  void _turnOffAllPumps() {
    if (_activeCount == 0) return;
    setState(() {
      for (var index = 0; index < _pumps.length; index++) {
        _pumps[index] = false;
      }
    });
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Semua pompa telah dimatikan')),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              const SizedBox(height: 20),
              HeroStatusCard(
                eyebrow: 'Mode Irigasi Aktif',
                title: '$_modeLabel • $_activeCount/3 Pompa',
                icon: Icons.water_drop_outlined,
                compact: true,
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF0B4F35), AppColors.brandPrimary],
                ),
              ),
              const SizedBox(height: 16),
              const MetricsStripCard(
                labelFirst: false,
                items: [
                  MetricStripItem(label: 'Debit Aliran', value: '15.4 L/m'),
                  MetricStripItem(label: 'Daya Aktif', value: '420 W'),
                  MetricStripItem(label: 'Target pH', value: '6.2 pH'),
                ],
              ),
              const SizedBox(height: 32),
              Text(
                'Kontrol Aktuator Fisik',
                style: AppTypography.headingSection.copyWith(fontSize: 24),
              ),
              const SizedBox(height: 12),
              ActuatorCard(
                title: 'Pompa Air',
                statusText: _pumps[0] ? 'Aktif' : 'Standby',
                isActive: _pumps[0],
                onToggle: (value) => _setPump(0, value),
                metricLabel: 'Target Laju Aliran',
                metricValue: '15.4 L/mnt',
                progress: 0.72,
              ),
              const SizedBox(height: 12),
              ActuatorCard(
                title: 'Pompa Nutrisi 1',
                statusText: _pumps[1] ? 'Aktif' : 'Standby',
                isActive: _pumps[1],
                onToggle: (value) => _setPump(1, value),
                metricLabel: 'Dosis Nutrisi (Target EC)',
                metricValue: '1.8 mS/cm',
                progress: 0.55,
              ),
              const SizedBox(height: 12),
              ActuatorCard(
                title: 'Pompa Nutrisi 2',
                statusText: _pumps[2] ? 'Aktif' : 'Standby',
                isActive: _pumps[2],
                onToggle: (value) => _setPump(2, value),
                metricLabel: 'Dosis Larutan pH',
                metricValue: '6.2 pH',
                progress: 0.42,
              ),
              const SizedBox(height: 20),
              AppButton(
                label: 'Matikan Semua Pompa',
                variant: AppButtonVariant.danger,
                onPressed: _activeCount == 0 ? null : _turnOffAllPumps,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: 2,
        onTap: (index) {
          if (index == 2) return;
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(
                  'Halaman ${AppBottomNav.defaultItems[index].label} segera hadir',
                ),
              ),
            );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return SizedBox(
      height: 40,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: _CircleIconButton(
              icon: Icons.arrow_back_rounded,
              onTap: () {
                if (Navigator.of(context).canPop()) {
                  Navigator.of(context).pop();
                }
              },
            ),
          ),
          Text(
            'Kontrol Irigasi',
            style: AppTypography.headingSection.copyWith(fontSize: 18),
          ),
          const Align(
            alignment: Alignment.centerRight,
            child: StatusBadge(
              label: 'Sinkron',
              tone: StatusBadgeTone.success,
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            ),
          ),
        ],
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.bgSurface,
      shape: const CircleBorder(
        side: BorderSide(color: AppColors.borderSubtle),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          width: 40,
          height: 40,
          child: Icon(icon, size: 18, color: AppColors.textPrimary),
        ),
      ),
    );
  }
}
