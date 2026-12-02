import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../providers/auth_provider.dart';
import '../../core/utils/validators.dart';
import '../../core/utils/app_feedback.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _bioCtrl = TextEditingController();
  final _experienceCtrl = TextEditingController();
  final _skillsCtrl = TextEditingController();
  final _ktpCtrl = TextEditingController();
  bool _obscurePass = true;
  bool _obscureConfirm = true;
  String _selectedRole = 'customer';

  XFile? _ktpPhotoFile;
  XFile? _applicationLetterFile;
  XFile? _supportingDocumentFile;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    _addressCtrl.dispose();
    _bioCtrl.dispose();
    _experienceCtrl.dispose();
    _skillsCtrl.dispose();
    _ktpCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDocument(String type) async {
    final picker = ImagePicker();
    final file = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (file != null) {
      setState(() {
        if (type == 'ktp') {
          _ktpPhotoFile = file;
        } else if (type == 'application') {
          _applicationLetterFile = file;
        } else if (type == 'supporting') {
          _supportingDocumentFile = file;
        }
      });
    }
  }

  Future<void> _handleRegister() async {
    if (!_formKey.currentState!.validate()) return;
    final auth = context.read<AuthProvider>();
    final ok = await auth.register(
      name: _nameCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
      password: _passCtrl.text,
      passwordConfirmation: _confirmCtrl.text,
      role: _selectedRole,
      address: _addressCtrl.text.trim().isNotEmpty ? _addressCtrl.text.trim() : null,
      bio: _selectedRole == 'technician' && _bioCtrl.text.trim().isNotEmpty
          ? _bioCtrl.text.trim()
          : null,
      yearsOfExperience: _selectedRole == 'technician'
          ? int.tryParse(_experienceCtrl.text.trim())
          : null,
      skills: _selectedRole == 'technician' && _skillsCtrl.text.trim().isNotEmpty
          ? _skillsCtrl.text.split(',').map((s) => s.trim()).where((s) => s.isNotEmpty).toList()
          : null,
      ktpNumber: _selectedRole == 'technician' && _ktpCtrl.text.trim().isNotEmpty
          ? _ktpCtrl.text.trim()
          : null,
      ktpPhoto: _selectedRole == 'technician' ? _ktpPhotoFile : null,
      applicationLetter: _selectedRole == 'technician' ? _applicationLetterFile : null,
      supportingDocument: _selectedRole == 'technician' ? _supportingDocumentFile : null,
    );
    if (!mounted) return;
    if (!ok) {
      AppFeedback.error(context, auth.errorMessage ?? 'Registrasi gagal.');
      return;
    }
    if (auth.isTechnician) {
      AppFeedback.success(context, 'Pengajuan pendaftaran teknisi berhasil dikirim.');
      Navigator.pushNamedAndRemoveUntil(context, AppRoutes.technicianPending, (r) => false);
    } else {
      AppFeedback.success(context, 'Registrasi berhasil.');
      Navigator.pushNamedAndRemoveUntil(context, AppRoutes.customerHome, (r) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 36),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (Navigator.canPop(context)) ...[
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: IconButton(
                        tooltip: 'Kembali',
                        onPressed: () => Navigator.maybePop(context),
                        icon: const Icon(Icons.arrow_back_rounded,
                            color: Colors.black87),
                      ),
                    ),
                  ] else
                    const SizedBox(height: 24),

                  // ── Logo ──────────────────────────────────────
                  const _KlikKomporLogo(),

                  const SizedBox(height: 28),

                  // ── Error banner ───────────────────────────────
                  if (auth.errorMessage != null) ...[
                    _ErrorBanner(message: auth.errorMessage!),
                    const SizedBox(height: 14),
                  ],

                  Text(
                    'Pilih jenis akun',
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: _RoleOption(
                          label: 'Pelanggan',
                          selected: _selectedRole == 'customer',
                          onTap: () =>
                              setState(() => _selectedRole = 'customer'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _RoleOption(
                          label: 'Teknisi',
                          selected: _selectedRole == 'technician',
                          onTap: () =>
                              setState(() => _selectedRole = 'technician'),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  // ── Field Nama Lengkap ─────────────────────────
                  _AuthField(
                    controller: _nameCtrl,
                    hint: 'Nama Lengkap',
                    icon: Icons.person_outline_rounded,
                    errorText: auth.getFieldError('name'),
                    validator: (v) => Validators.required(v, label: 'Nama'),
                  ),

                  const SizedBox(height: 12),

                  // ── Field Email ────────────────────────────────
                  _AuthField(
                    controller: _emailCtrl,
                    hint: 'Alamat Email',
                    icon: Icons.mail_outline_rounded,
                    keyboardType: TextInputType.emailAddress,
                    errorText: auth.getFieldError('email'),
                    validator: Validators.email,
                  ),

                  const SizedBox(height: 12),

                  // ── Field Nomor Telepon ────────────────────────
                  _AuthField(
                    controller: _phoneCtrl,
                    hint: 'Nomor Telepon (WhatsApp)',
                    icon: Icons.phone_outlined,
                    keyboardType: TextInputType.phone,
                    errorText: auth.getFieldError('phone'),
                    validator: (v) => (v == null || v.trim().length < 10)
                        ? 'Nomor telepon minimal 10 digit'
                        : null,
                  ),

                  const SizedBox(height: 12),

                  // ── Field Kata Sandi + eye ─────────────────────
                  _AuthField(
                    controller: _passCtrl,
                    hint: 'Kata Sandi',
                    icon: Icons.lock_outline_rounded,
                    obscureText: _obscurePass,
                    errorText: auth.getFieldError('password'),
                    suffixIcon: GestureDetector(
                      onTap: () => setState(() => _obscurePass = !_obscurePass),
                      child: Icon(
                        _obscurePass
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        size: 20,
                        color: Colors.black54,
                      ),
                    ),
                    validator: Validators.password,
                  ),

                  const SizedBox(height: 12),

                  // ── Field Konfirmasi + eye-off ─────────────────
                  _AuthField(
                    controller: _confirmCtrl,
                    hint: 'Konfirmasi Kata Sandi',
                    icon: Icons.lock_outline_rounded,
                    obscureText: _obscureConfirm,
                    suffixIcon: GestureDetector(
                      onTap: () =>
                          setState(() => _obscureConfirm = !_obscureConfirm),
                      child: Icon(
                        _obscureConfirm
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        size: 20,
                        color: Colors.black54,
                      ),
                    ),
                    validator: (v) =>
                        Validators.confirmPassword(v, _passCtrl.text),
                  ),

                  // ── Field Khusus Teknisi ───────────────────────
                  if (_selectedRole == 'technician') ...[
                    const SizedBox(height: 12),
                    _AuthField(
                      controller: _addressCtrl,
                      hint: 'Alamat Domisili',
                      icon: Icons.location_on_outlined,
                      validator: (v) => Validators.required(v, label: 'Alamat'),
                    ),
                    const SizedBox(height: 12),
                    _AuthField(
                      controller: _experienceCtrl,
                      hint: 'Pengalaman Servis (Tahun)',
                      icon: Icons.work_outline_rounded,
                      keyboardType: TextInputType.number,
                      validator: (v) =>
                          Validators.required(v, label: 'Pengalaman'),
                    ),
                    const SizedBox(height: 12),
                    _AuthField(
                      controller: _skillsCtrl,
                      hint: 'Keahlian (Contoh: Kompor Gas, Kompor Tanam)',
                      icon: Icons.build_outlined,
                    ),
                    const SizedBox(height: 12),
                    _AuthField(
                      controller: _ktpCtrl,
                      hint: 'Nomor KTP (16 Digit)',
                      icon: Icons.badge_outlined,
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 14),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Bukti Dokumen & Berkas Pendukung',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Lampirkan bukti dokumen identitas, lamaran kerja, atau keahlian:',
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          color: Colors.black54,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    _DocumentUploadCard(
                      title: 'Foto / Scan KTP',
                      subtitle: 'Unggah foto kartu identitas KTP',
                      icon: Icons.credit_card_rounded,
                      file: _ktpPhotoFile,
                      onPick: () => _pickDocument('ktp'),
                      onRemove: () => setState(() => _ktpPhotoFile = null),
                    ),
                    _DocumentUploadCard(
                      title: 'Surat Lamaran Pekerjaan / CV',
                      subtitle: 'Unggah berkas lamaran atau portofolio',
                      icon: Icons.description_outlined,
                      file: _applicationLetterFile,
                      onPick: () => _pickDocument('application'),
                      onRemove: () => setState(() => _applicationLetterFile = null),
                    ),
                    _DocumentUploadCard(
                      title: 'Sertifikat & Dokumen Pendukung',
                      subtitle: 'Sertifikat keahlian, ijazah, atau pelatihan',
                      icon: Icons.workspace_premium_outlined,
                      file: _supportingDocumentFile,
                      onPick: () => _pickDocument('supporting'),
                      onRemove: () => setState(() => _supportingDocumentFile = null),
                    ),
                  ],

                  const SizedBox(height: 18),

                  // ── Tombol Daftar ──────────────────────────────
                  _AuthButton(
                    label: 'Daftar Akun Baru',
                    isLoading: auth.isLoading,
                    onTap: _handleRegister,
                  ),

                  const SizedBox(height: 20),

                  // ── Link ke Login ──────────────────────────────
                  GestureDetector(
                    onTap: () {
                      auth.clearErrors();
                      Navigator.pop(context);
                    },
                    child: Text(
                      'Sudah punya akun? Masuk',
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: AppColors.primary,
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ═════════════════════════════════════════════════════════════════════════════
// SHARED AUTH WIDGETS
// ═════════════════════════════════════════════════════════════════════════════

class _KlikKomporLogo extends StatefulWidget {
  const _KlikKomporLogo();

  @override
  State<_KlikKomporLogo> createState() => _KlikKomporLogoState();
}

class _KlikKomporLogoState extends State<_KlikKomporLogo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);
    _animation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _animation,
      child: Image.asset(
        'assets/images/logo.png',
        width: 150,
        height: 130,
        fit: BoxFit.contain,
      ),
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  final String message;
  const _ErrorBanner({required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.dangerLight,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        message,
        style: GoogleFonts.inter(fontSize: 13, color: AppColors.danger),
        textAlign: TextAlign.center,
      ),
    );
  }
}

class _AuthField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final bool obscureText;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final String? errorText;
  final String? Function(String?)? validator;

  const _AuthField({
    required this.controller,
    required this.hint,
    required this.icon,
    this.obscureText = false,
    this.suffixIcon,
    this.keyboardType,
    this.errorText,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      style: GoogleFonts.inter(fontSize: 14, color: Colors.black87),
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xFFE8E8E8),
        hintText: hint,
        hintStyle: GoogleFonts.inter(
          fontSize: 14,
          color: Colors.black54,
          fontWeight: FontWeight.w400,
        ),
        prefixIcon: Icon(icon, size: 20, color: Colors.black54),
        suffixIcon: suffixIcon != null
            ? Padding(
                padding: const EdgeInsets.only(right: 12),
                child: suffixIcon,
              )
            : null,
        suffixIconConstraints:
            const BoxConstraints(minWidth: 40, minHeight: 40),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        errorText: errorText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFFCCCCCC), width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFFCCCCCC), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.danger, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.danger, width: 1.5),
        ),
        errorStyle: GoogleFonts.inter(fontSize: 11, color: AppColors.danger),
      ),
      validator: validator,
    );
  }
}

class _RoleOption extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _RoleOption({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.primary.withValues(alpha: 0.1)
              : const Color(0xFFE8E8E8),
          border: Border.all(
            color: selected ? AppColors.primary : const Color(0xFFCCCCCC),
            width: selected ? 1.5 : 1,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: selected ? AppColors.primary : Colors.black87,
          ),
        ),
      ),
    );
  }
}

class _AuthButton extends StatelessWidget {
  final String label;
  final bool isLoading;
  final VoidCallback onTap;

  const _AuthButton({
    required this.label,
    required this.isLoading,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 46,
      child: ElevatedButton(
        onPressed: isLoading ? null : onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: isLoading
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                    color: Colors.white, strokeWidth: 2.5),
              )
            : Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
      ),
    );
  }
}

class _DocumentUploadCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final XFile? file;
  final VoidCallback onPick;
  final VoidCallback onRemove;

  const _DocumentUploadCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.file,
    required this.onPick,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final hasFile = file != null;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF9F9F9),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: hasFile ? AppColors.success : const Color(0xFFCCCCCC),
          width: hasFile ? 1.5 : 1.0,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: hasFile ? AppColors.successLight : const Color(0xFFE8E8E8),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(
              hasFile ? Icons.check_circle_rounded : icon,
              size: 20,
              color: hasFile ? AppColors.success : Colors.black54,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  hasFile ? file!.name : subtitle,
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: hasFile ? AppColors.success : Colors.black54,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          if (hasFile)
            IconButton(
              icon: const Icon(Icons.close_rounded, size: 18, color: AppColors.danger),
              tooltip: 'Hapus berkas',
              onPressed: onRemove,
            )
          else
            TextButton.icon(
              onPressed: onPick,
              icon: const Icon(Icons.upload_file_rounded, size: 16),
              label: const Text('Unggah', style: TextStyle(fontSize: 11)),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primary,
                visualDensity: VisualDensity.compact,
              ),
            ),
        ],
      ),
    );
  }
}
