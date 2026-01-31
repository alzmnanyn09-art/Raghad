import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:samsung_notes/database/database_helper.dart';
import 'package:samsung_notes/database/models.dart';
import '../controllers/auth_controller.dart';

class NotesController extends GetxController {
  final RxList<Map<String, dynamic>> notes = <Map<String, dynamic>>[].obs;
  final RxList<Map<String, dynamic>> categories = <Map<String, dynamic>>[].obs;
  final RxBool isLoading = false.obs;

  // الحصول على currentUserId من AuthController
  int get currentUserId {
    try {
      return Get.find<AuthController>().currentUserId.value;
    } catch (e) {
      print('Error getting currentUserId: $e');
      return 1; // قيمة افتراضية للتجربة
    }
  }

  @override
  void onInit() {
    super.onInit();
    loadNotes();
    loadCategories();
  }

  Future<void> loadNotes() async {
    isLoading.value = true;
    try {
      final dbHelper = DatabaseHelper();
      final notesList = await dbHelper.getNotes(currentUserId);

      notes.assignAll(notesList.map((note) {
        return {
          'id': note.id,
          'title': note.title,
          'content': note.content,
          'category': note.category,
          'created_at': note.createdAt,
          'updated_at': note.updatedAt,
          'is_favorite': note.isFavorite,
          'note_object': note,
        };
      }).toList());
    } catch (e) {
      print('Error loading notes: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadCategories() async {
    try {
      // إنشاء قائمة بسيطة للتصنيفات
      final defaultCategories = [
        {'id': 1, 'name': 'General', 'color': '#2196F3', 'user_id': currentUserId},
        {'id': 2, 'name': 'Work', 'color': '#4CAF50', 'user_id': currentUserId},
        {'id': 3, 'name': 'Personal', 'color': '#FF9800', 'user_id': currentUserId},
        {'id': 4, 'name': 'Ideas', 'color': '#9C27B0', 'user_id': currentUserId},
      ];

      categories.assignAll(defaultCategories);
    } catch (e) {
      print('Error loading categories: $e');
    }
  }

  Future<void> createNote(String title, String content, String category) async {
    try {
      final dbHelper = DatabaseHelper();
      final now = DateTime.now().toIso8601String();

      final note = Note(
        title: title,
        content: content,
        userId: currentUserId,
        category: category,
        createdAt: now,
        updatedAt: now,
      );

      await dbHelper.insertNote(note);
      await loadNotes();

      Get.back();
      Get.snackbar(
        'Success'.tr,
        'note_created'.tr,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      print('Error creating note: $e');
      Get.snackbar(
        'Error'.tr,
        'Failed to create note'.tr,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> updateNote(int id, String title, String content, String category) async {
    try {
      final dbHelper = DatabaseHelper();
      final note = await dbHelper.getNoteById(id);

      if (note != null) {
        final updatedNote = Note(
          id: note.id,
          title: title,
          content: content,
          userId: note.userId,
          category: category,
          createdAt: note.createdAt,
          updatedAt: DateTime.now().toIso8601String(),
          isFavorite: note.isFavorite,
        );

        await dbHelper.updateNote(updatedNote);
        await loadNotes();

        Get.back();
        Get.snackbar(
          'Success'.tr,
          'note_updated'.tr,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print('Error updating note: $e');
    }
  }

  Future<void> deleteNote(int id) async {
    try {
      final dbHelper = DatabaseHelper();
      await dbHelper.deleteNote(id);
      notes.removeWhere((note) => note['id'] == id);

      Get.snackbar(
        'Success'.tr,
        'note_deleted'.tr,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      print('Error deleting note: $e');
    }
  }

  Future<void> toggleFavorite(int id, bool currentStatus) async {
    try {
      final dbHelper = DatabaseHelper();
      await dbHelper.toggleFavorite(id, currentStatus);

      // تحديث الحالة المحلية
      final index = notes.indexWhere((note) => note['id'] == id);
      if (index != -1) {
        notes[index]['is_favorite'] = !currentStatus;
        notes.refresh();
      }
    } catch (e) {
      print('Error toggling favorite: $e');
    }
  }

  // دالة مساعدة للحصول على اسم التصنيف
  String getCategoryName(String category) {
    try {
      final cat = categories.firstWhere(
            (c) => c['name'] == category,
        orElse: () => {'name': 'General'},
      );
      return cat['name'];
    } catch (e) {
      return 'General';
    }
  }

  // دالة للحصول على الملاحظات المفضلة
  List<Map<String, dynamic>> get favoriteNotes {
    return notes.where((note) => note['is_favorite'] == true).toList();
  }

  // دالة للحصول على الملاحظات حسب التصنيف
  List<Map<String, dynamic>> getNotesByCategory(String categoryName) {
    return notes.where((note) => note['category'] == categoryName).toList();
  }

  // دالة لإضافة تصنيف جديد
  Future<void> addCategory(String name, [String color = '#2196F3']) async {
    try {
      final newCategory = {
        'id': categories.length + 1,
        'name': name,
        'color': color,
        'user_id': currentUserId,
      };
      categories.add(newCategory);
      categories.refresh();
    } catch (e) {
      print('Error adding category: $e');
    }
  }

  // دالة لتحديث تصنيف
  Future<void> updateCategory(int id, String name) async {
    try {
      final index = categories.indexWhere((cat) => cat['id'] == id);
      if (index != -1) {
        categories[index]['name'] = name;
        categories.refresh();
      }
    } catch (e) {
      print('Error updating category: $e');
    }
  }

  // دالة لحذف تصنيف
  Future<void> deleteCategory(int id) async {
    try {
      categories.removeWhere((cat) => cat['id'] == id);
      categories.refresh();
    } catch (e) {
      print('Error deleting category: $e');
    }
  }

  // دالة للحصول على قائمة أسماء التصنيفات فقط
  List<String> get categoryNames {
    return categories.map((cat) => cat['name'].toString()).toList();
  }
}