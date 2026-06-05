import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../services/storage_service.dart';
import '../models/recognition_record.dart';
import '../l10n/app_localizations.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  late final StorageService _storageService;

  @override
  void initState() {
    super.initState();
    _storageService = StorageService();
  }

  String _formatDate(BuildContext context, DateTime date) {
    final loc = AppLocalizations.of(context)!;
    final now = DateTime.now();
    final time = '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';

    if (now.year == date.year && now.month == date.month && now.day == date.day) {
      return '${loc.today}, $time';
    }

    final yesterday = now.subtract(const Duration(days: 1));
    if (yesterday.year == date.year && yesterday.month == date.month && yesterday.day == date.day) {
      return '${loc.yesterday}, $time';
    }

    return '${date.day}/${date.month}/${date.year} $time';
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(loc.historyTitle)),
      body: ValueListenableBuilder(
        valueListenable: _storageService.box.listenable(),
        builder: (context, Box<RecognitionRecord> box, _) {
          if (box.isEmpty) {
            return Center(child: Text(loc.noRecords));
          }
          final records = box.toMap().entries.toList().reversed.toList();
          return ListView.builder(
            itemCount: records.length,
            itemBuilder: (context, index) {
              final entry = records[index];
              final recordKey = entry.key as int;
              final record = entry.value;
              return Dismissible(
                key: ValueKey(recordKey),
                direction: DismissDirection.endToStart,
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                onDismissed: (_) async {
                  await _storageService.deleteRecord(recordKey);
                },
                child: ListTile(
                  leading: const Icon(Icons.image),
                  title: Text(record.label),
                  subtitle: Text(
                    loc.confidenceLabel((record.confidence * 100).toStringAsFixed(1)),
                  ),
                  trailing: Text(
                    _formatDate(context, record.timestamp),
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}