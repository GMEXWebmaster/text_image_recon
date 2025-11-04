import 'package:flutter/material.dart';
import 'package:text_image_recon/localization/app_localizations.dart';
import 'package:text_image_recon/models/scan_result.dart';
import 'package:text_image_recon/screens/result_screen.dart';
import 'package:text_image_recon/services/database_service.dart';
import 'package:text_image_recon/services/storage_service.dart';
import 'package:text_image_recon/widgets/result_card.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<ScanResult> _results = [];
  bool _isLoading = true;
  bool _isSelectionMode = false;
  Set<int> _selectedIds = {};

  @override
  void initState() {
    super.initState();
    _loadResults();
  }

  Future<void> _loadResults() async {
    setState(() {
      _isLoading = true;
    });

    final results = await DatabaseService.instance.getAllScanResults();

    setState(() {
      _results = results;
      _isLoading = false;
      // Limpiar selección si está en modo selección
      if (_isSelectionMode) {
        _selectedIds.clear();
      }
    });
  }

  void _toggleSelectionMode() {
    setState(() {
      _isSelectionMode = !_isSelectionMode;
      _selectedIds.clear();
    });
  }

  void _toggleSelection(int id) {
    setState(() {
      if (_selectedIds.contains(id)) {
        _selectedIds.remove(id);
      } else {
        _selectedIds.add(id);
      }
    });
  }

  void _selectAll() {
    setState(() {
      _selectedIds = _results
          .where((r) => r.id != null)
          .map((r) => r.id!)
          .toSet();
    });
  }

  void _deselectAll() {
    setState(() {
      _selectedIds.clear();
    });
  }

  Future<void> _deleteSelected() async {
    if (_selectedIds.isEmpty) return;

    final localizations = AppLocalizations.of(context)!;
    
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(localizations.deleteSelected),
        content: Text(
          localizations.deleteSelectedConfirmation(_selectedIds.length),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(localizations.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            child: Text(localizations.delete),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      // Eliminar imágenes de almacenamiento
      for (final id in _selectedIds) {
        final result = _results.firstWhere(
          (r) => r.id == id,
          orElse: () => _results.first,
        );
        await StorageService.deleteImage(result.imagePath);
      }

      // Eliminar de la base de datos
      await DatabaseService.instance.deleteMultipleScanResults(
        _selectedIds.toList(),
      );

      // Salir del modo selección y recargar
      setState(() {
        _isSelectionMode = false;
        _selectedIds.clear();
      });

      _loadResults();
    }
  }

  Future<void> _deleteResult(ScanResult result) async {
    final localizations = AppLocalizations.of(context)!;
    
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(localizations.delete),
        content: Text(localizations.deleteConfirmation),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(localizations.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            child: Text(localizations.delete),
          ),
        ],
      ),
    );

    if (confirmed == true && result.id != null) {
      await StorageService.deleteImage(result.imagePath);
      await DatabaseService.instance.deleteScanResult(result.id!);
      _loadResults();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: _isSelectionMode
            ? Text(localizations.selected(_selectedIds.length))
            : Text(localizations.history),
        leading: _isSelectionMode
            ? IconButton(
                icon: const Icon(Icons.close),
                onPressed: _toggleSelectionMode,
              )
            : null,
        actions: [
          if (_isSelectionMode) ...[
            if (_selectedIds.length < _results.length)
              IconButton(
                icon: const Icon(Icons.select_all),
                tooltip: localizations.selectAll,
                onPressed: _selectAll,
              )
            else
              IconButton(
                icon: const Icon(Icons.deselect),
                tooltip: localizations.deselectAll,
                onPressed: _deselectAll,
              ),
            if (_selectedIds.isNotEmpty)
              IconButton(
                icon: const Icon(Icons.delete),
                tooltip: localizations.deleteSelected,
                onPressed: _deleteSelected,
              ),
          ] else ...[
            IconButton(
              icon: const Icon(Icons.checklist),
              tooltip: localizations.select,
              onPressed: _toggleSelectionMode,
            ),
          ],
        ],
      ),
      body: _isLoading
          ? Center(
              child: CircularProgressIndicator(
                color: theme.colorScheme.primary,
              ),
            )
          : _results.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.history,
                        size: 64,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        localizations.noHistory,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _loadResults,
                  child: ListView.builder(
                    itemCount: _results.length,
                    itemBuilder: (context, index) {
                      final result = _results[index];
                      final isSelected = result.id != null &&
                          _selectedIds.contains(result.id);
                      
                      return ResultCard(
                        result: result,
                        isSelectionMode: _isSelectionMode,
                        isSelected: isSelected,
                        onDelete: _isSelectionMode ? null : () => _deleteResult(result),
                        onTap: _isSelectionMode
                            ? () {
                                if (result.id != null) {
                                  _toggleSelection(result.id!);
                                }
                              }
                            : () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => ResultScreen(result: result),
                                  ),
                                );
                              },
                      );
                    },
                  ),
                ),
    );
  }
}
