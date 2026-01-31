import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/notes_controller.dart';
import '../controllers/auth_controller.dart';
import '../controllers/language_controller.dart';
import 'note_detail_page.dart';
import 'settings_page.dart';

class HomePage extends StatelessWidget {
  final NotesController _notesController = Get.find();
  final AuthController _authController = Get.find();
  final LanguageController _languageController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('app_title'.tr),
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              // Search functionality
            },
          ),
          IconButton(
            icon: Icon(Icons.settings),
            onPressed: () {
              Get.to(() => SettingsPage());
            },
          ),
        ],
      ),
      body: Obx(() {
        if (_notesController.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        if (_notesController.notes.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.note_add, size: 80, color: Colors.grey),
                SizedBox(height: 20),
                Text(
                  'no_notes'.tr,
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
                SizedBox(height: 10),
                Text(
                  'create_first_note'.tr,
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          itemCount: _notesController.notes.length,
          itemBuilder: (context, index) {
            final note = _notesController.notes[index];
            return Card(
              margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: ListTile(
                leading: CircleAvatar(
                  child: Text(note['title'][0]),
                ),
                title: Text(
                  note['title'],
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 4),
                    Text(
                      note['content'].length > 50
                          ? '${note['content'].substring(0, 50)}...'
                          : note['content'],
                      style: TextStyle(fontSize: 14),
                    ),
                    SizedBox(height: 4),
                    Row(
                      children: [
                        Chip(
                          label: Text(note['category']),
                          backgroundColor: Colors.blue[50],
                        ),
                        Spacer(),
                        if (note['is_favorite'])
                          Icon(Icons.favorite, color: Colors.red, size: 16),
                      ],
                    ),
                  ],
                ),
                trailing: PopupMenuButton(
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      child: Text('Edit'.tr),
                      value: 'edit',
                    ),
                    PopupMenuItem(
                      child: Text(note['is_favorite'] ? 'Remove Favorite' : 'Add to Favorites'),
                      value: 'favorite',
                    ),
                    PopupMenuItem(
                      child: Text('Delete'.tr, style: TextStyle(color: Colors.red)),
                      value: 'delete',
                    ),
                  ],
                  onSelected: (value) {
                    if (value == 'edit') {
                      Get.to(() => NoteDetailPage(noteId: note['id']));
                    } else if (value == 'favorite') {
                      _notesController.toggleFavorite(
                        note['id'],
                        note['is_favorite'],
                      );
                    } else if (value == 'delete') {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text('Delete Note'.tr),
                          content: Text('Are you sure?'.tr),
                          actions: [
                            TextButton(
                              onPressed: () => Get.back(),
                              child: Text('Cancel'.tr),
                            ),
                            TextButton(
                              onPressed: () {
                                _notesController.deleteNote(note['id']);
                                Get.back();
                              },
                              child: Text('Delete'.tr, style: TextStyle(color: Colors.red)),
                            ),
                          ],
                        ),
                      );
                    }
                  },
                ),
                onTap: () {
                  Get.to(() => NoteDetailPage(noteId: note['id']));
                },
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showCreateNoteDialog(context);
        },
        child: Icon(Icons.add),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 30,
                    child: Text(
                      _authController.currentUserName.value.isNotEmpty
                          ? _authController.currentUserName.value[0]
                          : 'U',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    _authController.currentUserName.value,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    _authController.currentUserName.value.isNotEmpty
                        ? 'Welcome back!'
                        : '',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Icon(Icons.notes),
              title: Text('All Notes'.tr),
              onTap: () {
                Get.back();
              },
            ),
            ListTile(
              leading: Icon(Icons.favorite),
              title: Text('Favorites'.tr),
              onTap: () {
                // Show favorite notes
              },
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text('Settings'.tr),
              onTap: () {
                Get.back();
                Get.to(() => SettingsPage());
              },
            ),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text('Logout'.tr),
              onTap: () {
                _authController.logout();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showCreateNoteDialog(BuildContext context) {
    final titleController = TextEditingController();
    final contentController = TextEditingController();
    String selectedCategory = 'General';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('create_note'.tr),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  labelText: 'title'.tr,
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 10),
              TextField(
                controller: contentController,
                decoration: InputDecoration(
                  labelText: 'content'.tr,
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: selectedCategory,
                decoration: InputDecoration(
                  labelText: 'category'.tr,
                  border: OutlineInputBorder(),
                ),
                items: ['General', 'Work', 'Personal', 'Ideas']
                    .map((category) => DropdownMenuItem(
                  value: category,
                  child: Text(category),
                ))
                    .toList(),
                onChanged: (value) {
                  selectedCategory = value!;
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('cancel'.tr),
          ),
          ElevatedButton(
            onPressed: () {
              if (titleController.text.isNotEmpty) {
                _notesController.createNote(
                  titleController.text,
                  contentController.text,
                  selectedCategory,
                );
              }
            },
            child: Text('save'.tr),
          ),
        ],
      ),
    );
  }
}
