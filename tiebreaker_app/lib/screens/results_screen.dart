import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import '../services/decision_services.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final result = Provider.of<DecisionServices>(context).currentResult;

    if (result == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Analysis Result')),
        body: const Center(child: Text('No results available.')),
      );
    }

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Analysis Result'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.list), text: 'Pros/Cons'),
              Tab(icon: Icon(Icons.table_chart), text: 'Comparison'),
              Tab(icon: Icon(Icons.analytics), text: 'SWOT'),
            ],
          ),
        ),
        body: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16.0),
              color: Theme.of(context).colorScheme.primaryContainer.withOpacity(0.3),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Decision Analysis for:',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    result.decision,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontStyle: FontStyle.italic,
                        ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _buildMarkdownTab(result.prosAndCons),
                  _buildMarkdownTab(result.comparisonTable),
                  _buildMarkdownTab(result.swotAnalysis),
                ],
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
          label: const Text('New Analysis'),
          icon: const Icon(Icons.refresh),
        ),
      ),
    );
  }

  Widget _buildMarkdownTab(String data) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Markdown(
        data: data,
        selectable: true,
        shrinkWrap: false,
      ),
    );
  }
}
