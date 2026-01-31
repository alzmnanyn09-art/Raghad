import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/notes_controller.dart';

class NoteDetailPage extends StatefulWidget {
  final int noteId;

  NoteDetailPage({required this.noteId});

  @override
  _NoteDetailPageState createState() => _NoteDetailPageState();
}

class _NoteDetailPageState extends State<NoteDetailPage> {
  final NotesController _notesController = Get.find();
  late TextEditingController _titleController;
  late TextEditingController _contentController;
  late String _selectedCategory;
  late Map<String, dynamic> _note;

  @override
  void initState() {
    super.initState();
    _note = _notesController.notes.firstWhere(
          (note) => note['id'] == widget.noteId,
      orElse: () => {},
    );

    _titleController = TextEditingController(text: _note['title']);
    _contentController = TextEditingController(text: _note['content']);
    _selectedCategory = _note['category'] ?? 'General';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('edit_note'.tr),
        actions: [
          IconButton(
            icon: Icon(Icons.save),
            onPressed: _updateNote,
          ),
          IconButton(
            icon: Icon(_note['is_favorite'] ? Icons.favorite : Icons.favorite_border),
            onPressed: () {
              _notesController.toggleFavorite(widget.noteId, _note['is_favorite']);
              setState(() {
                _note['is_favorite'] = !_note['is_favorite'];
              });
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                hintText: 'title'.tr,
                border: InputBorder.none,
                hintStyle: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            DropdownButton<String>(
              value: _selectedCategory,
              items: ['General', 'Work', 'Personal', 'Ideas']
                  .map((category) => DropdownMenuItem(
                value: category,
                child: Text(category),
              ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _selectedCategory = value!;
                });
              },
            ),
            SizedBox(height: 16),
            Expanded(
              child: TextField(
                controller: _contentController,
                decoration: InputDecoration(
                  hintText: 'content'.tr,
                  border: InputBorder.none,
                ),
                maxLines: null,
                expands: true,
                keyboardType: TextInputType.multiline,
              ),
            ),
            SizedBox(height: 20),
            Text(
              'Created: ${_formatDate(_note['created_at'])}',
              style: TextStyle(color: Colors.grey),
            ),
            Text(
              'Updated: ${_formatDate(_note['updated_at'])}',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  void _updateNote() {
    if (_titleController.text.isNotEmpty) {
      _notesController.updateNote(
        widget.noteId,
        _titleController.text,
        _contentController.text,
        _selectedCategory,
      );
    }
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute}';
    } catch (e) {
      return dateString;
    }
  }}