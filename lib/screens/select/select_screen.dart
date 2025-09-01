import 'package:favorite_team/data/teams_repository.dart';
import 'package:favorite_team/data/user_setting_repository.dart';
import 'package:favorite_team/model/team.dart';
import 'package:flutter/material.dart';

class SelectScreen extends StatefulWidget {
  const SelectScreen({super.key});

  @override
  State<SelectScreen> createState() => _SelectScreenState();
}

class _SelectScreenState extends State<SelectScreen> {

  final userSettingsRepository = UserSettingsRepository();
  final teamsRepository = TeamsRepository();

  late Future<List<Team>> _teamsFuture;
  List<Team> _allTeam = [];
  List<Team> _filteredTeams = [];

  @override
  void initState() { 
    super.initState();
    _teamsFuture = teamsRepository.load();
  }

   @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text('Escolha seu time')),
      body: FutureBuilder<List<Team>>(
        future: _teamsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done){
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Text('Erro ao carregar times: ${snapshot.error}'),
            );
          }
          final teams = snapshot.data ?? [];
          if (teams.isEmpty) {
            return const Center(child: Text('Nenhum time encontrado'));
          }
          if (_allTeam.isEmpty) {
            _allTeam = teams;
            _filteredTeams = teams;
          }
          return Column(
            children: [
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(12),
                  itemCount: _filteredTeams.length,
                  separatorBuilder: (_, __) =>const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final t = _filteredTeams[index];
                    return Card(
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () async {
                          await userSettingsRepository.setTeam(t);
                          if (context.mounted) Navigator.pop(context);
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              Image.asset(
                                t.logo,
                                width: 56,
                                height: 56,
                                fit: BoxFit.contain,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(t.name,
                                style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                ),
                                ),),
                              const Icon(Icons.chevron_right),
                            ],
                          )
                        ),
                      )
                    );
                  }
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}