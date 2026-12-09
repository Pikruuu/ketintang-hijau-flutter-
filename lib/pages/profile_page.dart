import 'package:flutter/material.dart';
import '../components/components.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  static const List<String> _displayModes = ['Terang', 'Gelap', 'Ikuti Sistem'];

  String _displayMode = 'Terang';
  bool _sensorNotification = true;
  bool _autoCalibration = true;
  bool _iotSync = true;

  void _showSnack(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _pickDisplayMode() async {
    final selected = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.bgSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.modal),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Mode Tampilan', style: AppTypography.headingSection),
                const SizedBox(height: 4),
                Text(
                  'Sesuaikan tema aplikasi AgroPulse.',
                  style: AppTypography.bodyRegular,
                ),
                const SizedBox(height: 12),
                for (final mode in _displayModes)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(mode, style: AppTypography.bodyMedium),
                    trailing: mode == _displayMode
                        ? const Icon(
                            Icons.check_rounded,
                            size: 20,
                            color: AppColors.brandPrimary,
                          )
                        : null,
                    onTap: () => Navigator.of(context).pop(mode),
                  ),
              ],
            ),
          ),
        );
      },
    );

    if (selected != null && selected != _displayMode) {
      setState(() => _displayMode = selected);
    }
  }

  void _toggleIot() {
    setState(() => _iotSync = !_iotSync);
    _showSnack(_iotSync ? 'Sinkronisasi IoT diaktifkan' : 'Sinkronisasi IoT dimatikan');
  }

  void _contactTeam() {
    AppModalDialog.show(
      context: context,
      title: 'Hubungi Tim',
      description:
          'Tim agronomis Telkom AgroLab siap membantu. Kami akan menghubungi Anda melalui WhatsApp dalam 1x24 jam.',
      icon: Icons.support_agent_rounded,
      iconColor: AppColors.brandPrimary,
      iconBackgroundColor: AppColors.brandSoft,
      primaryLabel: 'Kirim Permintaan',
      onPrimaryPressed: () {
        Navigator.of(context).pop();
        _showSnack('Permintaan terkirim ke tim agronomis');
      },
    );
  }

  void _downloadReport() {
    AppModalDialog.show(
      context: context,
      title: 'Unduh Laporan',
      description:
          'Laporan siklus tanam Paprika hari ke-24 akan diunduh sebagai berkas PDF.',
      icon: Icons.download_rounded,
      iconColor: AppColors.statusInfo,
      iconBackgroundColor: AppColors.statusInfoSoft,
      primaryLabel: 'Unduh PDF',
      onPrimaryPressed: () {
        Navigator.of(context).pop();
        _showSnack('Laporan sedang diunduh');
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgSurface,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 16),
              _buildProfileCard(),
              const SizedBox(height: 16),
              const CropCycleCard(
                title: 'Siklus Tanam: Paprika',
                progress: 0.40,
                subtitle: 'Hari ke-24 dari 60 • Fase Generatif',
              ),
              const SizedBox(height: 24),
              Text(
                'Pengaturan & Integrasi',
                style: AppTypography.headingSection.copyWith(fontSize: 18),
              ),
              const SizedBox(height: 12),
              _buildSettingsCard(),
              const SizedBox(height: 20),
              AppButton(
                label: 'Hubungi Tim',
                onPressed: _contactTeam,
              ),
              const SizedBox(height: 12),
              AppButton(
                label: 'Unduh Laporan',
                variant: AppButtonVariant.secondary,
                onPressed: _downloadReport,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: 3,
        onTap: (index) {
          if (index == 3) return;
          _showSnack(
            'Halaman ${AppBottomNav.defaultItems[index].label} segera hadir',
          );
        },
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Expanded(
          child: Text('Profil Agronomis', style: AppTypography.displayPageTitle),
        ),
        PopupMenuButton<String>(
          icon: const Icon(
            Icons.more_vert_rounded,
            color: AppColors.textMuted,
          ),
          color: AppColors.bgSurface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.md),
            side: const BorderSide(color: AppColors.borderSubtle),
          ),
          onSelected: _showSnack,
          itemBuilder: (context) => const [
            PopupMenuItem(value: 'Pengaturan akun dibuka', child: Text('Pengaturan Akun')),
            PopupMenuItem(value: 'Pusat bantuan dibuka', child: Text('Pusat Bantuan')),
            PopupMenuItem(value: 'Anda keluar dari akun', child: Text('Keluar')),
          ],
        ),
      ],
    );
  }

  Widget _buildProfileCard() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.bgSurface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.borderSubtle, width: 1),
        boxShadow: AppShadows.card,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.borderSubtle, width: 2),
              image: const DecorationImage(
                image: AssetImage('assets/images/avatar_agronomist.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Dr. Aris Setiawan',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.headingSection.copyWith(fontSize: 17),
                ),
                const SizedBox(height: 2),
                Text(
                  'Lead Agronomist • Telkom AgroLab',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.bodyRegular,
                ),
                const SizedBox(height: 8),
                const StatusBadge(
                  label: 'Terverifikasi',
                  tone: StatusBadgeTone.success,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsCard() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.bgSurface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.borderSubtle, width: 1),
        boxShadow: AppShadows.card,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            _SettingRow(
              label: 'Mode Tampilan',
              onTap: _pickDisplayMode,
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _displayMode,
                    style: AppTypography.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.chevron_right_rounded,
                    size: 18,
                    color: AppColors.textMuted,
                  ),
                ],
              ),
            ),
            _divider(),
            _SettingRow(
              label: 'Notifikasi Sensor',
              trailing: AppToggleSwitch(
                value: _sensorNotification,
                onChanged: (value) =>
                    setState(() => _sensorNotification = value),
              ),
            ),
            _divider(),
            _SettingRow(
              label: 'Kalibrasi Otomatis',
              trailing: AppToggleSwitch(
                value: _autoCalibration,
                onChanged: (value) =>
                    setState(() => _autoCalibration = value),
              ),
            ),
            _divider(),
            _SettingRow(
              label: 'Sinkronisasi IoT',
              onTap: _toggleIot,
              trailing: StatusBadge(
                label: _iotSync ? 'Aktif' : 'Nonaktif',
                tone: _iotSync
                    ? StatusBadgeTone.success
                    : StatusBadgeTone.neutral,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _divider() {
    return const Divider(
      height: 1,
      thickness: 1,
      indent: AppSpacing.lg,
      endIndent: AppSpacing.lg,
      color: AppColors.borderSubtle,
    );
  }
}

class _SettingRow extends StatelessWidget {
  const _SettingRow({
    required this.label,
    required this.trailing,
    this.onTap,
  });

  final String label;
  final Widget trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: 14,
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.bodyMedium,
              ),
            ),
            const SizedBox(width: 12),
            trailing,
          ],
        ),
      ),
    );
  }
}
