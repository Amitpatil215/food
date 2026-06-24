import 'package:flutter/material.dart';
import 'package:food/data/app_services.dart';
import 'package:food/data/constants/food_filter.dart';
import 'package:food/data/models/food_item_model.dart';
import 'package:food/providers/food_provider.dart';
import 'package:food/theme/app_theme.dart';
import 'package:food/widgets/food_image.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

/// Form to add or edit a user-created food item.
class AddFoodScreen extends StatefulWidget {
  const AddFoodScreen({super.key, this.foodId});

  final String? foodId;

  @override
  State<AddFoodScreen> createState() => _AddFoodScreenState();
}

class _AddFoodScreenState extends State<AddFoodScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _kcalCtrl = TextEditingController();
  final _proteinCtrl = TextEditingController();
  final _fatCtrl = TextEditingController();
  final _carbsCtrl = TextEditingController();
  final _portionCtrl = TextEditingController(text: '100');

  final _tags = <String>{};
  String? _imagePath;
  String _imageSource = 'local';
  bool _saving = false;
  FoodItemModel? _existing;

  bool get _isEdit => widget.foodId != null;

  @override
  void initState() {
    super.initState();
    if (_isEdit) _loadExisting();
  }

  Future<void> _loadExisting() async {
    final food = context.read<FoodProvider>().getById(widget.foodId!);
    if (food == null || !food.isCustom) {
      if (mounted) Navigator.pop(context);
      return;
    }
    setState(() {
      _existing = food;
      _nameCtrl.text = food.name;
      _kcalCtrl.text = food.kcalPer100g.toString();
      _proteinCtrl.text = food.proteinPer100g.toString();
      _fatCtrl.text = food.fatPer100g.toString();
      _carbsCtrl.text = food.carbsPer100g.toString();
      _portionCtrl.text = food.defaultPortionG.round().toString();
      _tags.addAll(food.tags);
      _imagePath = food.imagePath.isEmpty ? null : food.imagePath;
      _imageSource = food.imageSource;
    });
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _kcalCtrl.dispose();
    _proteinCtrl.dispose();
    _fatCtrl.dispose();
    _carbsCtrl.dispose();
    _portionCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    final path = await AppServices.instance.imageService.pickAndSave(source: source);
    if (path == null || !mounted) return;
    setState(() {
      _imagePath = path;
      _imageSource = 'local';
    });
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    try {
      final item = FoodItemModel(
        id: _existing?.id ?? const Uuid().v4(),
        name: _nameCtrl.text.trim(),
        imagePath: _imagePath ?? '',
        imageSource: _imagePath == null ? 'asset' : 'local',
        isCustom: true,
        tags: _tags.toList(),
        kcalPer100g: double.parse(_kcalCtrl.text),
        proteinPer100g: double.parse(_proteinCtrl.text),
        fatPer100g: double.parse(_fatCtrl.text),
        carbsPer100g: double.parse(_carbsCtrl.text),
        sugarG: _existing?.sugarG ?? 0,
        sodiumMg: _existing?.sodiumMg ?? 0,
        calciumMg: _existing?.calciumMg ?? 0,
        ironMg: _existing?.ironMg ?? 0,
        fibreG: _existing?.fibreG ?? 0,
        vitamins: _existing?.vitamins ?? const {},
        defaultPortionG: double.parse(_portionCtrl.text),
        satietyScore: _existing?.satietyScore ?? 0.5,
        satietyMinutes: _existing?.satietyMinutes ?? 90,
        glycemicProfile: _existing?.glycemicProfile ?? 'medium',
        createdAt: _existing?.createdAt ?? DateTime.now(),
      );

      final provider = context.read<FoodProvider>();
      if (_isEdit) {
        await provider.updateCustom(item);
      } else {
        await provider.addCustom(item);
      }
      if (!mounted) return;
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Save failed: $e')),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEdit ? 'Edit food' : 'Add food'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _ImagePicker(
              imagePath: _imagePath,
              imageSource: _imageSource,
              onGallery: () => _pickImage(ImageSource.gallery),
              onCamera: () => _pickImage(ImageSource.camera),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nameCtrl,
              decoration: const InputDecoration(labelText: 'Name *'),
              validator: (v) =>
                  v == null || v.trim().isEmpty ? 'Name required' : null,
            ),
            const SizedBox(height: 12),
            _MacroFields(
              kcal: _kcalCtrl,
              protein: _proteinCtrl,
              fat: _fatCtrl,
              carbs: _carbsCtrl,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _portionCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Default portion (g) *'),
              validator: _numValidator,
            ),
            const SizedBox(height: 16),
            Text('Tags', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                FoodFilter.veg,
                FoodFilter.highProtein,
                FoodFilter.lowCarb,
              ].map((tag) {
                final selected = _tags.contains(tag);
                return FilterChip(
                  label: Text(FoodFilter.chipLabels[tag]!),
                  selected: selected,
                  onSelected: (v) => setState(() {
                    v ? _tags.add(tag) : _tags.remove(tag);
                  }),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _saving ? null : _save,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.accent,
                minimumSize: const Size.fromHeight(48),
              ),
              child: Text(_saving ? 'Saving...' : 'Save food'),
            ),
          ],
        ),
      ),
    );
  }

  String? _numValidator(String? v) {
    if (v == null || v.isEmpty) return 'Required';
    if (double.tryParse(v) == null) return 'Enter a number';
    return null;
  }
}

class _ImagePicker extends StatelessWidget {
  const _ImagePicker({
    required this.imagePath,
    required this.imageSource,
    required this.onGallery,
    required this.onCamera,
  });

  final String? imagePath;
  final String imageSource;
  final VoidCallback onGallery;
  final VoidCallback onCamera;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(AppTheme.cardRadius),
          child: imagePath != null && imagePath!.isNotEmpty
              ? FoodImage(path: imagePath!, source: imageSource, height: 160, width: double.infinity)
              : Container(
                  height: 160,
                  width: double.infinity,
                  color: AppColors.card,
                  child: const Icon(Icons.add_a_photo, size: 40, color: AppColors.textSecondary),
                ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton.icon(onPressed: onGallery, icon: const Icon(Icons.photo), label: const Text('Gallery')),
            TextButton.icon(onPressed: onCamera, icon: const Icon(Icons.camera_alt), label: const Text('Camera')),
          ],
        ),
      ],
    );
  }
}

class _MacroFields extends StatelessWidget {
  const _MacroFields({
    required this.kcal,
    required this.protein,
    required this.fat,
    required this.carbs,
  });

  final TextEditingController kcal;
  final TextEditingController protein;
  final TextEditingController fat;
  final TextEditingController carbs;

  @override
  Widget build(BuildContext context) {
    String? validator(String? v) {
      if (v == null || v.isEmpty) return 'Required';
      if (double.tryParse(v) == null) return 'Number';
      return null;
    }

    return Column(
      children: [
        Text('Per 100g *', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Row(children: [
          Expanded(child: TextFormField(controller: kcal, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Kcal'), validator: validator)),
          const SizedBox(width: 8),
          Expanded(child: TextFormField(controller: protein, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Protein'), validator: validator)),
        ]),
        const SizedBox(height: 8),
        Row(children: [
          Expanded(child: TextFormField(controller: fat, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Fat'), validator: validator)),
          const SizedBox(width: 8),
          Expanded(child: TextFormField(controller: carbs, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Carbs'), validator: validator)),
        ]),
      ],
    );
  }
}
