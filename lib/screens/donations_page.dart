import 'package:flutter/material.dart';
import 'package:tivaouane_vision/theme.dart';
import 'package:tivaouane_vision/services/language_service.dart';
import 'package:tivaouane_vision/services/donation_service.dart';
import 'package:tivaouane_vision/models/donation.dart';

class DonationsPage extends StatefulWidget {
  final LanguageService languageService;

  const DonationsPage({super.key, required this.languageService});

  @override
  State<DonationsPage> createState() => _DonationsPageState();
}

class _DonationsPageState extends State<DonationsPage> {
  final DonationService _donationService = DonationService();
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _messageController = TextEditingController();
  String _selectedType = 'Mosquée';
  bool _isLoading = true;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _initService();
  }

  Future<void> _initService() async {
    await _donationService.init();
    setState(() => _isLoading = false);
  }

  Future<void> _submitDonation() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    final donation = Donation(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: 'user_1',
      amount: double.parse(_amountController.text),
      donationType: _selectedType,
      message: _messageController.text.isEmpty ? null : _messageController.text,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    await _donationService.addDonation(donation);

    setState(() => _isSubmitting = false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            widget.languageService.currentLanguage == 'ar'
                ? 'شكرا لتبرعك!'
                : widget.languageService.currentLanguage == 'wo'
                ? 'Jërëjëf ci sa dimbal!'
                : widget.languageService.currentLanguage == 'en'
                ? 'Thank you for your donation!'
                : 'Merci pour votre don!',
          ),
          backgroundColor: AppColors.success,
        ),
      );

      _amountController.clear();
      _messageController.clear();
      setState(() => _selectedType = 'Mosquée');
    }
  }

  @override
  void dispose() {
    _amountController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final isRtl = widget.languageService.currentLanguage == 'ar';
    final totalDonations = _donationService.getTotalDonations();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        widget.languageService.translate(widget.languageService.donations),
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.primary, AppColors.primaryDark],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Icon(Icons.volunteer_activism, size: 48, color: Colors.white),
                    const SizedBox(height: 16),
                    Text(
                      isRtl
                          ? 'ساهم في تطوير المسجد'
                          : widget.languageService.currentLanguage == 'wo'
                          ? 'Wëral ci yokk masjid bi'
                          : widget.languageService.currentLanguage == 'en'
                          ? 'Contribute to the mosque development'
                          : 'Contribuez au développement de la mosquée',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      isRtl
                          ? 'كل مساهمة تحدث فرقا'
                          : widget.languageService.currentLanguage == 'wo'
                          ? 'Bëpp dimbal dafa am solo'
                          : widget.languageService.currentLanguage == 'en'
                          ? 'Every contribution makes a difference'
                          : 'Chaque contribution fait la différence',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    if (totalDonations > 0) ...[
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '${totalDonations.toStringAsFixed(0)} XOF ${isRtl ? 'المجموع' : widget.languageService.currentLanguage == 'wo' ? 'ci bëpp' : widget.languageService.currentLanguage == 'en' ? 'total collected' : 'collectés au total'}',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 32),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.languageService.translate(widget.languageService.donationTypes),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _donationService.getDonationTypes().map((type) {
                          final isSelected = _selectedType == type;
                          return ChoiceChip(
                            label: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              child: Text(type),
                            ),
                            selected: isSelected,
                            onSelected: (selected) {
                              if (selected) setState(() => _selectedType = type);
                            },
                            backgroundColor: Colors.transparent,
                            selectedColor: AppColors.primary.withValues(alpha: 0.2),
                            side: BorderSide(
                              color: isSelected ? AppColors.primary : AppColors.lightDivider,
                              width: isSelected ? 2 : 1,
                            ),
                            labelStyle: TextStyle(
                              color: isSelected ? AppColors.primary : Theme.of(context).textTheme.bodyMedium?.color,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        widget.languageService.translate(widget.languageService.amount),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _amountController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          hintText: '10000',
                          suffixText: 'XOF',
                          prefixIcon: const Icon(Icons.attach_money),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return isRtl ? 'الرجاء إدخال المبلغ' : 'Veuillez entrer le montant';
                          }
                          if (double.tryParse(value) == null) {
                            return isRtl ? 'مبلغ غير صالح' : 'Montant invalide';
                          }
                          if (double.parse(value) <= 0) {
                            return isRtl ? 'يجب أن يكون المبلغ أكبر من 0' : 'Le montant doit être supérieur à 0';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 24),
                      Text(
                        widget.languageService.translate(widget.languageService.message),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _messageController,
                        maxLines: 3,
                        decoration: InputDecoration(
                          hintText: isRtl
                              ? 'رسالة اختيارية...'
                              : widget.languageService.currentLanguage == 'wo'
                              ? 'Bataaxal bu wërsëg...'
                              : widget.languageService.currentLanguage == 'en'
                              ? 'Optional message...'
                              : 'Message optionnel...',
                        ),
                      ),
                      const SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _isSubmitting ? null : _submitDonation,
                          child: _isSubmitting
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                  ),
                                )
                              : Text(widget.languageService.translate(widget.languageService.submit)),
                        ),
                      ),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
