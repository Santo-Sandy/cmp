import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../providers/auth_provider.dart';

class ProfileSetupScreen extends ConsumerStatefulWidget {
  const ProfileSetupScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends ConsumerState<ProfileSetupScreen> {
  late TextEditingController _firstNameController;
  late TextEditingController _lastNameController;
  late TextEditingController _companyController;
  String? _selectedAccountType;
  String? _selectedIndustry;
  bool _isLoading = false;
  String? _errorMessage;
  int _currentStep = 0;

  final List<String> _accountTypes = ['RCN', 'Kernel', 'Dual Product'];
  final List<String> _industries = [
    'Manufacturing',
    'Trading',
    'Distribution',
    'Retail',
    'Other'
  ];

  @override
  void initState() {
    super.initState();
    _firstNameController = TextEditingController();
    _lastNameController = TextEditingController();
    _companyController = TextEditingController();
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _companyController.dispose();
    super.dispose();
  }

  Future<void> _handleCompleteProfile() async {
    // Validate inputs
    if (_firstNameController.text.isEmpty ||
        _lastNameController.text.isEmpty ||
        _selectedAccountType == null ||
        _selectedIndustry == null) {
      setState(() {
        _errorMessage = 'Please fill all fields';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final authNotifier = ref.read(authStateProvider.notifier);
      final success = await authNotifier.completeProfileSetup(
        firstName: _firstNameController.text.trim(),
        lastName: _lastNameController.text.trim(),
        accountType: _selectedAccountType!.toLowerCase(),
        industry: _selectedIndustry!,
      );

      if (mounted) {
        if (success) {
          final userRole = ref.read(authStateProvider).userRole;
          final nextRoute = userRole == 'merchant'
              ? '/merchant/dashboard'
              : '/buyer/rcn-home';
          context.go(nextRoute);
        } else {
          setState(() {
            _errorMessage = 'Failed to complete profile setup';
          });
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = 'Error: ${e.toString()}';
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? const Color(0xFF122017) : const Color(0xFFF6F8F7),
      appBar: AppBar(
        title: const Text('Complete Your Profile'),
        elevation: 0,
        backgroundColor:
            isDark ? const Color(0xFF1F2937) : Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Step Indicator
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Step ${_currentStep + 1} of 2',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: theme.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: (_currentStep + 1) / 2,
                      minHeight: 4,
                      backgroundColor: isDark
                          ? Colors.white10
                          : Colors.black12,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        theme.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Error Message
              if (_errorMessage != null)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.red.withOpacity(0.3)),
                  ),
                  child: Text(
                    _errorMessage!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.red[700],
                    ),
                  ),
                ),
              if (_errorMessage != null) const SizedBox(height: 16),

              // Step 1: Personal Information
              if (_currentStep == 0) ...[
                Text(
                  'Personal Information',
                  style: theme.textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Text(
                  'Please provide your basic information',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: isDark
                        ? const Color(0xFF9CA3AF)
                        : const Color(0xFF6B7280),
                  ),
                ),
                const SizedBox(height: 24),
                TextField(
                  controller: _firstNameController,
                  decoration: const InputDecoration(
                    labelText: 'First Name',
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                  enabled: !_isLoading,
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _lastNameController,
                  decoration: const InputDecoration(
                    labelText: 'Last Name',
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                  enabled: !_isLoading,
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _companyController,
                  decoration: const InputDecoration(
                    labelText: 'Company Name (Optional)',
                    prefixIcon: Icon(Icons.business_outlined),
                  ),
                  enabled: !_isLoading,
                ),
              ],

              // Step 2: Account Configuration
              if (_currentStep == 1) ...[
                Text(
                  'Account Configuration',
                  style: theme.textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Text(
                  'Choose your account type and industry',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: isDark
                        ? const Color(0xFF9CA3AF)
                        : const Color(0xFF6B7280),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Account Type',
                  style: theme.textTheme.labelLarge,
                ),
                const SizedBox(height: 12),
                Column(
                  children: _accountTypes.map((type) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: _isLoading
                              ? null
                              : () {
                                  setState(() {
                                    _selectedAccountType = type;
                                  });
                                },
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: _selectedAccountType == type
                                    ? theme.primaryColor
                                    : isDark
                                        ? Colors.white12
                                        : Colors.black12,
                                width:
                                    _selectedAccountType == type ? 2 : 1,
                              ),
                              borderRadius: BorderRadius.circular(8),
                              color: _selectedAccountType == type
                                  ? theme.primaryColor.withOpacity(0.1)
                                  : Colors.transparent,
                            ),
                            child: Row(
                              children: [
                                Radio<String>(
                                  value: type,
                                  groupValue: _selectedAccountType,
                                  onChanged: _isLoading
                                      ? null
                                      : (value) {
                                          setState(() {
                                            _selectedAccountType = value;
                                          });
                                        },
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    type,
                                    style: theme.textTheme.bodyMedium,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 24),
                Text(
                  'Industry',
                  style: theme.textTheme.labelLarge,
                ),
                const SizedBox(height: 12),
                DropdownMenu<String>(
                  width: double.infinity,
                  label: const Text('Select Industry'),
                  dropdownMenuEntries: _industries
                      .map((industry) => DropdownMenuEntry(
                            value: industry,
                            label: industry,
                          ))
                      .toList(),
                  onSelected: (value) {
                    setState(() {
                      _selectedIndustry = value;
                    });
                  },
                ),
              ],

              const SizedBox(height: 40),

              // Navigation Buttons
              Row(
                children: [
                  if (_currentStep > 0)
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _isLoading
                            ? null
                            : () {
                                setState(() {
                                  _currentStep--;
                                });
                              },
                        child: const Text('Back'),
                      ),
                    ),
                  if (_currentStep > 0)
                    const SizedBox(width: 16),
                  Expanded(
                    child: FilledButton(
                      onPressed: _isLoading
                          ? null
                          : (_currentStep < 1
                              ? () {
                                  setState(() {
                                    _currentStep++;
                                  });
                                }
                              : _handleCompleteProfile),
                      child: _isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor:
                                    AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            )
                          : Text(
                              _currentStep < 1 ? 'Next' : 'Complete Setup',
                            ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
