// // import 'package:doit_app/db/db_function.dart';
// import 'package:doit_app/db/db_models.dart';
// import 'package:doit_app/notes_module/functions/note_function.dart';
// import 'package:doit_app/notes_module/screens/create_note_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:hive_flutter/hive_flutter.dart';
// import 'package:intl/intl.dart';
// import 'package:share_plus/share_plus.dart';

// class NoteDetailScreen extends StatefulWidget {
//   final int noteIndex;

//   const NoteDetailScreen({super.key, required this.noteIndex});

//   @override
//   State<NoteDetailScreen> createState() => _NoteDetailScreenState();
// }

// class _NoteDetailScreenState extends State<NoteDetailScreen> {
//   late final Box<NoteModel> noteBox;
//   bool _isReadingMode = false;
//   bool _showSearch = false;
//   final TextEditingController _searchController = TextEditingController();
//   String _searchQuery = '';
//   final ScrollController _scrollController = ScrollController();

//   // Available colors for notes
//   final List<Color> noteColors = [
//     Colors.white,
//     const Color(0xFFFFF3E0), // Light Orange
//     const Color(0xFFE8F5E9), // Light Green
//     const Color(0xFFE3F2FD), // Light Blue
//     const Color(0xFFF3E5F5), // Light Purple
//     const Color(0xFFFFF9C4), // Light Yellow
//     const Color(0xFFFFEBEE), // Light Red
//     const Color(0xFFE0F2F1), // Light Teal
//     const Color(0xFFFCE4EC), // Light Pink
//     const Color(0xFFEDE7F6), // Light Deep Purple
//   ];

//   @override
//   void initState() {
//     super.initState();
//     noteBox = Hive.box<NoteModel>('noteBox');
//   }

//   @override
//   void dispose() {
//     _searchController.dispose();
//     _scrollController.dispose();
//     super.dispose();
//   }

//   Future<void> _showDeleteConfirmation(String title) async {
//     if (!mounted) return;
//     await showDialog<void>(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//           title: const Row(
//             children: [
//               Icon(
//                 Icons.warning_amber_rounded,
//                 color: Color.fromARGB(255, 221, 83, 104),
//               ),
//               SizedBox(width: 8),
//               Text('Delete Note'),
//             ],
//           ),
//           content: Text('Are you sure you want to delete "$title"?'),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.of(context).pop(),
//               child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
//             ),
//             ElevatedButton(
//               onPressed: () async {
//                 await NoteDB.deleteNote(widget.noteIndex);
//                 if (!mounted) return;
//                 Navigator.of(context).pop();
//                 Navigator.of(context).pop();
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(
//                     content: Text('$title deleted'),
//                     backgroundColor: const Color.fromARGB(255, 221, 83, 104),
//                   ),
//                 );
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: const Color.fromARGB(255, 221, 83, 104),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//               ),
//               child: const Text(
//                 'Delete',
//                 style: TextStyle(color: Colors.white),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   void _shareNote(String title, String content) {
//     final shareText = '$title\n\n$content';
//     Share.share(shareText, subject: title);
//   }

//   void _copyToClipboard(String title, String content) {
//     final copyText = '$title\n\n$content';
//     Clipboard.setData(ClipboardData(text: copyText));
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(
//         content: Text('Note copied to clipboard'),
//         duration: Duration(seconds: 2),
//         backgroundColor: Color.fromARGB(255, 221, 83, 104),
//       ),
//     );
//   }

//   int _getWordCount(String text) {
//     if (text.trim().isEmpty) return 0;
//     return text.trim().split(RegExp(r'\s+')).length;
//   }

//   int _getCharCount(String text) {
//     return text.length;
//   }

//   void _showStatsDialog(String content) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//         title: const Row(
//           children: [
//             Icon(Icons.analytics_outlined, color: Color(0xFFFFA7A7)),
//             SizedBox(width: 8),
//             Text('Note Statistics'),
//           ],
//         ),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _buildStatRow(
//               Icons.title,
//               'Words',
//               _getWordCount(content).toString(),
//             ),
//             const SizedBox(height: 12),
//             _buildStatRow(
//               Icons.text_fields,
//               'Characters',
//               _getCharCount(content).toString(),
//             ),
//             const SizedBox(height: 12),
//             _buildStatRow(
//               Icons.space_bar,
//               'Characters (no spaces)',
//               content.replaceAll(RegExp(r'\s'), '').length.toString(),
//             ),
//           ],
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Close'),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildStatRow(IconData icon, String label, String value) {
//     return Row(
//       children: [
//         Icon(icon, size: 20, color: Colors.grey[600]),
//         const SizedBox(width: 8),
//         Text('$label: ', style: TextStyle(color: Colors.grey[700])),
//         Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
//       ],
//     );
//   }

//   void _showColorPicker(NoteModel note) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//         title: const Text('Choose Note Color'),
//         content: SizedBox(
//           width: double.maxFinite,
//           child: GridView.builder(
//             shrinkWrap: true,
//             gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisCount: 5,
//               crossAxisSpacing: 10,
//               mainAxisSpacing: 10,
//             ),
//             itemCount: noteColors.length,
//             itemBuilder: (context, index) {
//               return GestureDetector(
//                 onTap: () async {
//                   note.colorIndex = index;
//                   await note.save();
//                   setState(() {});
//                   Navigator.pop(context);
//                 },
//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: noteColors[index],
//                     shape: BoxShape.circle,
//                     border: Border.all(
//                       color: note.colorIndex == index
//                           ? const Color.fromARGB(255, 221, 83, 104)
//                           : Colors.grey[300]!,
//                       width: note.colorIndex == index ? 3 : 1,
//                     ),
//                   ),
//                   child: note.colorIndex == index
//                       ? const Icon(
//                           Icons.check,
//                           color: Color.fromARGB(255, 221, 83, 104),
//                         )
//                       : null,
//                 ),
//               );
//             },
//           ),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Cancel'),
//           ),
//         ],
//       ),
//     );
//   }

//   void _showTagsDialog(NoteModel note) {
//     final TextEditingController tagController = TextEditingController();
//     showDialog(
//       context: context,
//       builder: (context) => StatefulBuilder(
//         builder: (context, setDialogState) => AlertDialog(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//           title: const Row(
//             children: [
//               Icon(Icons.label_outline, color: Color(0xFFFFA7A7)),
//               SizedBox(width: 8),
//               Text('Manage Tags'),
//             ],
//           ),
//           content: SizedBox(
//             width: double.maxFinite,
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Row(
//                   children: [
//                     Expanded(
//                       child: TextField(
//                         controller: tagController,
//                         decoration: InputDecoration(
//                           hintText: 'Enter tag name',
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 8),
//                     IconButton(
//                       icon: const Icon(Icons.add, color: Color(0xFFFFA7A7)),
//                       onPressed: () {
//                         if (tagController.text.trim().isNotEmpty) {
//                           setDialogState(() {
//                             note.tags = [
//                               ...note.tags,
//                               tagController.text.trim(),
//                             ];
//                           });
//                           note.save();
//                           setState(() {});
//                           tagController.clear();
//                         }
//                       },
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 16),
//                 if (note.tags.isNotEmpty)
//                   Wrap(
//                     spacing: 8,
//                     runSpacing: 8,
//                     children: note.tags.map((tag) {
//                       return Chip(
//                         label: Text(tag),
//                         deleteIcon: const Icon(Icons.close, size: 18),
//                         onDeleted: () {
//                           setDialogState(() {
//                             note.tags = note.tags
//                                 .where((t) => t != tag)
//                                 .toList();
//                           });
//                           note.save();
//                           setState(() {});
//                         },
//                         backgroundColor: const Color(0xFFFFF3E0),
//                       );
//                     }).toList(),
//                   )
//                 else
//                   Text(
//                     'No tags added yet',
//                     style: TextStyle(color: Colors.grey[600]),
//                   ),
//               ],
//             ),
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text('Done'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   void _showFontSizeDialog(NoteModel note) {
//     showDialog(
//       context: context,
//       builder: (context) => StatefulBuilder(
//         builder: (context, setDialogState) => AlertDialog(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//           title: const Text('Font Size'),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Text(
//                 'Aa',
//                 style: TextStyle(
//                   fontSize: note.fontSize,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               const SizedBox(height: 16),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text('Small'),
//                   Text('${note.fontSize.toInt()}'),
//                   const Text('Large'),
//                 ],
//               ),
//               Slider(
//                 value: note.fontSize,
//                 min: 12,
//                 max: 24,
//                 divisions: 12,
//                 activeColor: const Color.fromARGB(255, 221, 83, 104),
//                 onChanged: (value) {
//                   setDialogState(() {
//                     note.fontSize = value;
//                   });
//                   note.save();
//                   setState(() {});
//                 },
//               ),
//             ],
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text('Done'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildSearchBar() {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       color: Colors.white,
//       child: TextField(
//         controller: _searchController,
//         autofocus: true,
//         decoration: InputDecoration(
//           hintText: 'Search in note...',
//           prefixIcon: const Icon(Icons.search, color: Color(0xFFFFA7A7)),
//           suffixIcon: IconButton(
//             icon: const Icon(Icons.close, color: Color(0xFFFFA7A7)),
//             onPressed: () {
//               setState(() {
//                 _showSearch = false;
//                 _searchQuery = '';
//                 _searchController.clear();
//               });
//             },
//           ),
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8),
//             borderSide: const BorderSide(color: Color(0xFFFFA7A7)),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8),
//             borderSide: const BorderSide(
//               color: Color.fromARGB(255, 221, 83, 104),
//             ),
//           ),
//         ),
//         onChanged: (value) {
//           setState(() {
//             _searchQuery = value;
//           });
//         },
//       ),
//     );
//   }

//   TextSpan _buildHighlightedText(
//     String text,
//     String query,
//     TextStyle baseStyle,
//   ) {
//     if (query.isEmpty) {
//       return TextSpan(text: text, style: baseStyle);
//     }

//     final List<TextSpan> spans = [];
//     final String lowerText = text.toLowerCase();
//     final String lowerQuery = query.toLowerCase();
//     int start = 0;

//     while (start < text.length) {
//       final int index = lowerText.indexOf(lowerQuery, start);
//       if (index == -1) {
//         spans.add(TextSpan(text: text.substring(start), style: baseStyle));
//         break;
//       }

//       if (index > start) {
//         spans.add(
//           TextSpan(text: text.substring(start, index), style: baseStyle),
//         );
//       }

//       spans.add(
//         TextSpan(
//           text: text.substring(index, index + query.length),
//           style: baseStyle.copyWith(
//             backgroundColor: Colors.yellow,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       );

//       start = index + query.length;
//     }

//     return TextSpan(children: spans);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final note = noteBox.getAt(widget.noteIndex);

//     if (note == null) {
//       return Scaffold(
//         appBar: AppBar(
//           backgroundColor: Colors.white,
//           elevation: 0,
//           leading: IconButton(
//             icon: const Icon(Icons.arrow_back, color: Color(0xFFFFA7A7)),
//             onPressed: () => Navigator.pop(context),
//           ),
//         ),
//         body: const Center(child: Text('Note not found')),
//       );
//     }

//     final title = note.title.trim().isNotEmpty ? note.title : 'Untitled Note';
//     final dateToShow = note.updatedAt ?? note.createdAt;
//     final dateString = DateFormat('MMMM dd, yyyy • h:mm a').format(dateToShow);
//     final backgroundColor = note.isDarkMode
//         ? Colors.grey[900]!
//         : noteColors[note.colorIndex % noteColors.length];
//     final textColor = note.isDarkMode ? Colors.white : Colors.grey[800]!;

//     if (_isReadingMode) {
//       return Scaffold(
//         backgroundColor: backgroundColor,
//         body: SafeArea(
//           child: Stack(
//             children: [
//               SingleChildScrollView(
//                 controller: _scrollController,
//                 padding: const EdgeInsets.all(24),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const SizedBox(height: 48),
//                     Text(
//                       title,
//                       style: TextStyle(
//                         fontSize: 32,
//                         fontWeight: FontWeight.bold,
//                         color: note.isDarkMode
//                             ? Colors.white
//                             : const Color.fromARGB(255, 221, 83, 104),
//                       ),
//                     ),
//                     const SizedBox(height: 24),
//                     RichText(
//                       text: _buildHighlightedText(
//                         note.content,
//                         _searchQuery,
//                         TextStyle(
//                           fontSize: note.fontSize,
//                           color: textColor,
//                           height: 1.8,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               Positioned(
//                 top: 8,
//                 right: 8,
//                 child: IconButton(
//                   icon: Icon(
//                     Icons.fullscreen_exit,
//                     color: note.isDarkMode
//                         ? Colors.white
//                         : const Color(0xFFFFA7A7),
//                   ),
//                   onPressed: () {
//                     setState(() {
//                       _isReadingMode = false;
//                     });
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//       );
//     }

//     return Scaffold(
//       backgroundColor: backgroundColor,
//       appBar: _showSearch
//           ? null
//           : AppBar(
//               backgroundColor: note.isDarkMode
//                   ? Colors.grey[850]
//                   : Colors.white,
//               elevation: 0,
//               leading: IconButton(
//                 icon: Icon(
//                   Icons.arrow_back,
//                   color: note.isDarkMode
//                       ? Colors.white
//                       : const Color(0xFFFFA7A7),
//                 ),
//                 onPressed: () => Navigator.pop(context),
//               ),
//               title: Text(
//                 'Note Details',
//                 style: TextStyle(
//                   color: note.isDarkMode
//                       ? Colors.white
//                       : const Color.fromARGB(255, 221, 83, 104),
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               centerTitle: true,
//               actions: [
//                 IconButton(
//                   icon: Icon(
//                     Icons.search,
//                     color: note.isDarkMode
//                         ? Colors.white
//                         : const Color(0xFFFFA7A7),
//                   ),
//                   onPressed: () {
//                     setState(() {
//                       _showSearch = true;
//                     });
//                   },
//                 ),
//                 IconButton(
//                   icon: Icon(
//                     note.isFavorite ? Icons.favorite : Icons.favorite_border,
//                     color: note.isFavorite
//                         ? const Color.fromARGB(255, 221, 83, 104)
//                         : (note.isDarkMode
//                               ? Colors.white
//                               : const Color(0xFFFFA7A7)),
//                   ),
//                   onPressed: () async {
//                     await NoteDB.toggleFavorite(widget.noteIndex);
//                     setState(() {});
//                   },
//                 ),
//                 PopupMenuButton<String>(
//                   icon: Icon(
//                     Icons.more_vert,
//                     color: note.isDarkMode
//                         ? Colors.white
//                         : const Color(0xFFFFA7A7),
//                   ),
//                   onSelected: (value) {
//                     switch (value) {
//                       case 'edit':
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) =>
//                                 CreateNoteScreen(editIndex: widget.noteIndex),
//                           ),
//                         ).then((_) => setState(() {}));
//                         break;
//                       case 'share':
//                         _shareNote(title, note.content);
//                         break;
//                       case 'copy':
//                         _copyToClipboard(title, note.content);
//                         break;
//                       case 'stats':
//                         _showStatsDialog(note.content);
//                         break;
//                       case 'tags':
//                         _showTagsDialog(note);
//                         break;
//                       case 'color':
//                         _showColorPicker(note);
//                         break;
//                       case 'fontSize':
//                         _showFontSizeDialog(note);
//                         break;
//                       case 'darkMode':
//                         note.isDarkMode = !note.isDarkMode;
//                         note.save();
//                         setState(() {});
//                         break;
//                       case 'readingMode':
//                         setState(() {
//                           _isReadingMode = true;
//                         });
//                         break;
//                       case 'delete':
//                         _showDeleteConfirmation(title);
//                         break;
//                     }
//                   },
//                   itemBuilder: (context) => [
//                     const PopupMenuItem(
//                       value: 'edit',
//                       child: Row(
//                         children: [
//                           Icon(Icons.edit_outlined, color: Color(0xFFFFA7A7)),
//                           SizedBox(width: 8),
//                           Text('Edit'),
//                         ],
//                       ),
//                     ),
//                     const PopupMenuItem(
//                       value: 'share',
//                       child: Row(
//                         children: [
//                           Icon(Icons.share_outlined, color: Color(0xFFFFA7A7)),
//                           SizedBox(width: 8),
//                           Text('Share'),
//                         ],
//                       ),
//                     ),
//                     const PopupMenuItem(
//                       value: 'copy',
//                       child: Row(
//                         children: [
//                           Icon(Icons.copy_outlined, color: Color(0xFFFFA7A7)),
//                           SizedBox(width: 8),
//                           Text('Copy'),
//                         ],
//                       ),
//                     ),
//                     const PopupMenuItem(
//                       value: 'stats',
//                       child: Row(
//                         children: [
//                           Icon(
//                             Icons.analytics_outlined,
//                             color: Color(0xFFFFA7A7),
//                           ),
//                           SizedBox(width: 8),
//                           Text('Statistics'),
//                         ],
//                       ),
//                     ),
//                     const PopupMenuDivider(),
//                     const PopupMenuItem(
//                       value: 'tags',
//                       child: Row(
//                         children: [
//                           Icon(Icons.label_outline, color: Color(0xFFFFA7A7)),
//                           SizedBox(width: 8),
//                           Text('Manage Tags'),
//                         ],
//                       ),
//                     ),
//                     const PopupMenuItem(
//                       value: 'color',
//                       child: Row(
//                         children: [
//                           Icon(
//                             Icons.palette_outlined,
//                             color: Color(0xFFFFA7A7),
//                           ),
//                           SizedBox(width: 8),
//                           Text('Change Color'),
//                         ],
//                       ),
//                     ),
//                     const PopupMenuItem(
//                       value: 'fontSize',
//                       child: Row(
//                         children: [
//                           Icon(Icons.format_size, color: Color(0xFFFFA7A7)),
//                           SizedBox(width: 8),
//                           Text('Font Size'),
//                         ],
//                       ),
//                     ),
//                     PopupMenuItem(
//                       value: 'darkMode',
//                       child: Row(
//                         children: [
//                           Icon(
//                             note.isDarkMode
//                                 ? Icons.light_mode
//                                 : Icons.dark_mode,
//                             color: const Color(0xFFFFA7A7),
//                           ),
//                           const SizedBox(width: 8),
//                           Text(note.isDarkMode ? 'Light Mode' : 'Dark Mode'),
//                         ],
//                       ),
//                     ),
//                     const PopupMenuItem(
//                       value: 'readingMode',
//                       child: Row(
//                         children: [
//                           Icon(Icons.fullscreen, color: Color(0xFFFFA7A7)),
//                           SizedBox(width: 8),
//                           Text('Reading Mode'),
//                         ],
//                       ),
//                     ),
//                     const PopupMenuDivider(),
//                     const PopupMenuItem(
//                       value: 'delete',
//                       child: Row(
//                         children: [
//                           Icon(Icons.delete_outline, color: Colors.red),
//                           SizedBox(width: 8),
//                           Text('Delete'),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//       body: Column(
//         children: [
//           if (_showSearch) _buildSearchBar(),
//           Expanded(
//             child: SingleChildScrollView(
//               controller: _scrollController,
//               child: Padding(
//                 padding: const EdgeInsets.all(20),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       title,
//                       style: TextStyle(
//                         fontSize: 28,
//                         fontWeight: FontWeight.bold,
//                         color: note.isDarkMode
//                             ? Colors.white
//                             : const Color.fromARGB(255, 221, 83, 104),
//                       ),
//                     ),
//                     const SizedBox(height: 8),
//                     Row(
//                       children: [
//                         Icon(
//                           Icons.access_time,
//                           size: 16,
//                           color: note.isDarkMode
//                               ? Colors.grey[400]
//                               : Colors.grey[500],
//                         ),
//                         const SizedBox(width: 6),
//                         Text(
//                           dateString,
//                           style: TextStyle(
//                             fontSize: 13,
//                             color: note.isDarkMode
//                                 ? Colors.grey[400]
//                                 : Colors.grey[600],
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 12),
//                     if (note.tags.isNotEmpty)
//                       Wrap(
//                         spacing: 8,
//                         runSpacing: 8,
//                         children: note.tags.map((tag) {
//                           return Chip(
//                             label: Text(
//                               tag,
//                               style: const TextStyle(fontSize: 12),
//                             ),
//                             backgroundColor: note.isDarkMode
//                                 ? Colors.grey[700]
//                                 : const Color(0xFFFFF3E0),
//                             labelStyle: TextStyle(
//                               color: note.isDarkMode
//                                   ? Colors.white
//                                   : Colors.black87,
//                             ),
//                           );
//                         }).toList(),
//                       ),
//                     const SizedBox(height: 20),
//                     Divider(
//                       color: note.isDarkMode
//                           ? Colors.grey[700]
//                           : Colors.grey[300],
//                       thickness: 1,
//                     ),
//                     const SizedBox(height: 20),
//                     SelectableText.rich(
//                       _buildHighlightedText(
//                         note.content,
//                         _searchQuery,
//                         TextStyle(
//                           fontSize: note.fontSize,
//                           color: textColor,
//                           height: 1.6,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) =>
//                   CreateNoteScreen(editIndex: widget.noteIndex),
//             ),
//           ).then((_) => setState(() {}));
//         },
//         backgroundColor: const Color.fromARGB(255, 221, 83, 104),
//         foregroundColor: Colors.white,
//         elevation: 6,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//         child: const Icon(Icons.edit),
//       ),
//     );
//   }
// }
