import 'package:flutter/material.dart';
import 'main.dart';

class AddEventScreen extends StatefulWidget {
  static const String routeName = 'add_event';

  const AddEventScreen({super.key});

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  int _selectedCategoryIndex = 0;
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  final List<Map<String, dynamic>> _categories = [
    {
      'nameEn': 'Book club',
      'nameAr': 'نادي الكتاب',
      'icon': Icons.menu_book_rounded,
      'image': 'assets/images/book_club.png',
    },
    {
      'nameEn': 'Sport',
      'nameAr': 'رياضة',
      'icon': Icons.directions_bike_rounded,
      'image': 'assets/images/image12.png',
    },
    {
      'nameEn': 'Birthday',
      'nameAr': 'عيد ميلاد',
      'icon': Icons.cake_rounded,
      'image': 'assets/images/event_birthday.png',
    },
    {
      'nameEn': 'Meeting',
      'nameAr': 'اجتماع',
      'icon': Icons.groups_rounded,
      'image': 'assets/images/event_meeting.png',
    },
    {
      'nameEn': 'Exhibition',
      'nameAr': 'معرض',
      'icon': Icons.palette_rounded,
      'image': 'assets/images/event_exhibition.png',
    },
    {
      'nameEn': 'Workshop',
      'nameAr': 'ورشة عمل',
      'icon': Icons.build_rounded,
      'image': 'assets/images/being_creative.png',
    },
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: now,
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF5669FF),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _pickTime() async {
    final now = TimeOfDay.now();
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? now,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF5669FF),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  void _addEvent(bool isEnglish) {
    if (_formKey.currentState?.validate() ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isEnglish ? 'Event added successfully!' : 'تمت إضافة الفعالية بنجاح!',
          ),
          backgroundColor: const Color(0xFF5669FF),
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final myApp = MyApp.of(context);
    final isEnglish = myApp?.isEnglish ?? true;
    final isDarkMode = myApp?.isDarkMode ?? false;

    final selectedImage = _categories[_selectedCategoryIndex]['image'];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: isDarkMode ? Colors.white : const Color(0xFF1C1C1C),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          isEnglish ? 'Add event' : 'إضافة فعالية',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: isDarkMode ? Colors.white : const Color(0xFF1C1C1C),
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Event Banner Image (Dynamic per Category: image12.png / book_club.png, etc.)
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    height: 180,
                    width: double.infinity,
                    color: isDarkMode ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
                    child: Image.asset(
                      selectedImage,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Image.asset(
                          'assets/images/image12.png',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Image.asset(
                              'assets/images/image 12.png',
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return const Center(
                                  child: Icon(
                                    Icons.sports_soccer_rounded,
                                    size: 80,
                                    color: Color(0xFF5669FF),
                                  ),
                                );
                              },
                            );
                          },
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Horizontal Category Selection Chips
                SizedBox(
                  height: 46,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: _categories.length,
                    itemBuilder: (context, index) {
                      final isSelected = index == _selectedCategoryIndex;
                      final categoryName = isEnglish
                          ? _categories[index]['nameEn']
                          : _categories[index]['nameAr'];

                      return Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: ChoiceChip(
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() {
                              _selectedCategoryIndex = index;
                            });
                          },
                          avatar: Icon(
                            _categories[index]['icon'],
                            size: 18,
                            color: isSelected ? Colors.white : const Color(0xFF5669FF),
                          ),
                          label: Text(
                            categoryName,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: isSelected ? Colors.white : const Color(0xFF5669FF),
                            ),
                          ),
                          selectedColor: const Color(0xFF5669FF),
                          backgroundColor: isDarkMode
                              ? const Color(0xFF1E293B)
                              : Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: const BorderSide(
                              color: Color(0xFF5669FF),
                              width: 1.5,
                            ),
                          ),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          showCheckmark: false,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 20),

                // Title Label & TextFormField
                Text(
                  isEnglish ? 'Title' : 'العنوان',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isDarkMode ? Colors.white : const Color(0xFF1C1C1C),
                  ),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _titleController,
                  style: TextStyle(
                    color: isDarkMode ? Colors.white : Colors.black87,
                  ),
                  decoration: InputDecoration(
                    hintText: isEnglish ? 'Event Title' : 'عنوان الفعالية',
                    hintStyle: TextStyle(
                      color: isDarkMode ? Colors.grey[500] : const Color(0xFF7B7B7B),
                    ),
                    prefixIcon: const Icon(
                      Icons.edit_note_rounded,
                      color: Color(0xFF7B7B7B),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: Color(0xFF7B7B7B)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: isDarkMode ? Colors.grey[700]! : const Color(0xFF7B7B7B),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(
                        color: Color(0xFF5669FF),
                        width: 2,
                      ),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return isEnglish ? 'Title is required' : 'العنوان مطلوب';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Description Label & TextFormField
                Text(
                  isEnglish ? 'Description' : 'الوصف',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isDarkMode ? Colors.white : const Color(0xFF1C1C1C),
                  ),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _descriptionController,
                  maxLines: 4,
                  style: TextStyle(
                    color: isDarkMode ? Colors.white : Colors.black87,
                  ),
                  decoration: InputDecoration(
                    hintText:
                        isEnglish ? 'Event Description....' : 'وصف الفعالية....',
                    hintStyle: TextStyle(
                      color: isDarkMode ? Colors.grey[500] : const Color(0xFF7B7B7B),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: Color(0xFF7B7B7B)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: isDarkMode ? Colors.grey[700]! : const Color(0xFF7B7B7B),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(
                        color: Color(0xFF5669FF),
                        width: 2,
                      ),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return isEnglish ? 'Description is required' : 'الوصف مطلوب';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Event Date Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.calendar_month_outlined,
                          color: Color(0xFF1C1C1C),
                          size: 22,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          isEnglish ? 'Event Date' : 'تاريخ الفعالية',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: isDarkMode ? Colors.white : const Color(0xFF1C1C1C),
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: _pickDate,
                      child: Text(
                        _selectedDate == null
                            ? (isEnglish ? 'Choose date' : 'اختر التاريخ')
                            : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF5669FF),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Event Time Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.access_time_rounded,
                          color: Color(0xFF1C1C1C),
                          size: 22,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          isEnglish ? 'Event Time' : 'وقت الفعالية',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: isDarkMode ? Colors.white : const Color(0xFF1C1C1C),
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: _pickTime,
                      child: Text(
                        _selectedTime == null
                            ? (isEnglish ? 'Choose time' : 'اختر الوقت')
                            : _selectedTime!.format(context),
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF5669FF),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),

                // Add Event Button
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () => _addEvent(isEnglish),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF5669FF),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      isEnglish ? 'Add event' : 'إضافة فعالية',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
