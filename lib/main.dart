import 'package:flutter/material.dart';

void main() {
  runApp(const VBallApp());
}

class VBallApp extends StatelessWidget {
  const VBallApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bump Set Stats',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0E7490),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF4F7FB),
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: Color(0xFF102A43),
        ),
      ),
      home: const MainApp(),
    );
  }
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  int _selectedIndex = 0;
  final List<MatchHistoryEntry> _matchHistory = [];

  @override
  void initState() {
    super.initState();
    _matchHistory.addAll([
      MatchHistoryEntry(
        team1Name: 'Badgers',
        team2Name: 'Boilermakers',
        completedAt: DateTime(2026, 5, 12),
        team1Sets: 3,
        team2Sets: 1,
        setScores: [
          SetScore(team1Score: 25, team2Score: 19),
          SetScore(team1Score: 22, team2Score: 25),
          SetScore(team1Score: 25, team2Score: 18),
          SetScore(team1Score: 25, team2Score: 21),
        ],
        playerStats: [
          RecordedPlayerStats(name: 'Sarah Johnson', number: '12', kills: 14, blocks: 3, assists: 2, digs: 5),
          RecordedPlayerStats(name: 'Emma Davis', number: '7', kills: 9, blocks: 1, assists: 8, digs: 7),
          RecordedPlayerStats(name: 'Jessica Chen', number: '3', kills: 6, blocks: 4, assists: 1, digs: 3),
          RecordedPlayerStats(name: 'Alex Martinez', number: '11', kills: 11, blocks: 2, assists: 4, digs: 6),
          RecordedPlayerStats(name: 'Jordan White', number: '6', kills: 4, blocks: 0, assists: 5, digs: 10),
          RecordedPlayerStats(name: 'Megan Harper', number: '9', kills: 7, blocks: 2, assists: 3, digs: 8),
        ],
      ),
      MatchHistoryEntry(
        team1Name: 'JV Badgers',
        team2Name: 'JV Cornhuskers',
        completedAt: DateTime(2026, 5, 9),
        team1Sets: 3,
        team2Sets: 0,
        setScores: [
          SetScore(team1Score: 25, team2Score: 14),
          SetScore(team1Score: 25, team2Score: 20),
          SetScore(team1Score: 25, team2Score: 17),
        ],
        playerStats: [
          RecordedPlayerStats(name: 'Taylor Smith', number: '5', kills: 10, blocks: 1, assists: 12, digs: 4),
          RecordedPlayerStats(name: 'Morgan Lee', number: '9', kills: 8, blocks: 2, assists: 6, digs: 5),
          RecordedPlayerStats(name: 'Jordan Brown', number: '2', kills: 12, blocks: 3, assists: 1, digs: 2),
        ],
      ),
    ]);
  }

  void _handleMatchFinished(MatchHistoryEntry entry) {
    setState(() {
      _matchHistory.insert(0, entry);
      _selectedIndex = 0;
    });
    _showMatchSavedToast();
  }

  void _showMatchSavedToast() {
    final overlay = Overlay.of(context);
    final overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: 16,
        right: 16,
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.black87,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'Game was saved',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
      ),
    );
    overlay.insert(overlayEntry);
    Future.delayed(const Duration(seconds: 2), () => overlayEntry.remove());
  }

  void _openMatchDetails(MatchHistoryEntry entry) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => MatchDetailsPage(entry: entry),
      ),
    );
  }

  static List<TeamCardData> _getTeamsForNewGame() {
    return [
      TeamCardData(
        name: 'Badgers',
        players: [
          PlayerCardData(name: 'Mimi Colyer', number: '12'),
          PlayerCardData(name: 'Sarah Franklin', number: '7'),
          PlayerCardData(name: 'Carter Booth', number: '3'),
          PlayerCardData(name: 'Anna Smrek', number: '11'),
          PlayerCardData(name: 'Devyn Robinson', number: '6'),
          PlayerCardData(name: 'Julia Orzol', number: '9'),
          PlayerCardData(name: 'Charlie Fuerbringer', number: '5'),
          PlayerCardData(name: 'Carter Booth', number: '10'),
        ],
      ),
      TeamCardData(
        name: 'JV Badgers',
        players: [
          PlayerCardData(name: 'Taylor Smith', number: '5'),
          PlayerCardData(name: 'Morgan Lee', number: '9'),
          PlayerCardData(name: 'Jordan Brown', number: '2'),
          PlayerCardData(name: 'Alexis Turner', number: '4'),
          PlayerCardData(name: 'Ryan Wilson', number: '8'),
          PlayerCardData(name: 'Sydney Davis', number: '1'),
          PlayerCardData(name: 'Sophia Rivera', number: '5'),
        ],
      ),
      TeamCardData(
        name: 'Freshman',
        players: [
          PlayerCardData(name: 'Casey Wilson', number: '1'),
          PlayerCardData(name: 'Riley Garcia', number: '8'),
          PlayerCardData(name: 'Avery Rodriguez', number: '4'),
          PlayerCardData(name: 'Tyler Moore', number: '10'),
          PlayerCardData(name: 'Jordan Lee', number: '11'),
          PlayerCardData(name: 'Morgan Taylor', number: '12'),
          PlayerCardData(name: 'Sydney Anderson', number: '7'),
          PlayerCardData(name: 'Alexis Turner', number: '4'),
        ],
      ),
    ];
  }

  static List<TeamCardData> _getLeagueTeams() {
    return [
      TeamCardData(
        name: 'Boilermakers',
        players: [
          PlayerCardData(name: 'Jessica Martinez', number: '1'),
          PlayerCardData(name: 'Amanda Lee', number: '2'),
          PlayerCardData(name: 'Sophie Brown', number: '3'),
          PlayerCardData(name: 'Victoria Jones', number: '4'),
        ],
      ),
      TeamCardData(
        name: 'Cornhuskers',
        players: [
          PlayerCardData(name: 'Megan Wilson', number: '5'),
          PlayerCardData(name: 'Lauren Davis', number: '6'),
          PlayerCardData(name: 'Nicole Garcia', number: '7'),
        ],
      ),
      TeamCardData(
        name: 'Hawkeyes',
        players: [
          PlayerCardData(name: 'Brianna Anderson', number: '8'),
          PlayerCardData(name: 'Kayla Taylor', number: '9'),
          PlayerCardData(name: 'Jasmine White', number: '10'),
        ],
      ),
      TeamCardData(
        name: 'Buckeyes',
        players: [
          PlayerCardData(name: 'Rachel Harris', number: '11'),
          PlayerCardData(name: 'Chloe Martin', number: '12'),
        ],
      ),
      TeamCardData(
        name: 'Ducks',
        players: [
          PlayerCardData(name: 'Olivia Thompson', number: '13'),
          PlayerCardData(name: 'Sophia Jackson', number: '14'),
        ],
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomePage(),
      const TeamsPage(),
      NewGamePage(
        userTeams: _getTeamsForNewGame(),
        leagueTeams: _getLeagueTeams(),
        onMatchFinished: _handleMatchFinished,
      ),
      HistoryPage(
        entries: _matchHistory,
        onViewDetails: _openMatchDetails,
      ),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month_rounded),
            label: 'Teams',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_circle_outline_rounded),
            selectedIcon: Icon(Icons.add_circle_rounded),
            label: 'New Game',
          ),
          NavigationDestination(
            icon: Icon(Icons.history_outlined),
            selectedIcon: Icon(Icons.history_rounded),
            label: 'History',
          ),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    const accent = Color(0xFF0E7490);
    const ink = Color(0xFF102A43);

    const nextGame = _MatchCardData(
      title: 'Badgers vs Boilermakers',
      subtitle: 'Tomorrow • 6:00 PM',
      score: '05/14',
      status: 'Focus: serve receive and first-ball side-out',
    );

    final upcomingGames = <_MatchCardData>[
      const _MatchCardData(
        title: 'JV Badgers vs JV Cornhuskers',
        subtitle: 'Thu • 5:00 PM',
        score: '05/15',
        status: 'Home match',
      ),
      const _MatchCardData(
        title: 'Badgers vs Gophers',
        subtitle: 'Sat • 11:30 AM',
        score: '05/18',
        status: 'Tournament pool play',
      ),
    ];

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Bump Set Stats',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFEAF4F8), Color(0xFFF4F7FB)],
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            children: [
              _HeroCard(accent: accent, ink: ink),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const _SectionHeader(title: 'Next Game', ink: ink),
                ],
              ),
              const SizedBox(height: 8),
              const _MatchCard(match: nextGame),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const _SectionHeader(title: 'Upcoming Games', ink: ink),
                ],
              ),
              const SizedBox(height: 8),
              ...upcomingGames.map(
                (game) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _MatchCard(match: game),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TeamsPage extends StatefulWidget {
  const TeamsPage({super.key});

  @override
  State<TeamsPage> createState() => _TeamsPageState();
}

class _TeamsPageState extends State<TeamsPage> {
  late List<TeamCardData> teams;

  @override
  void initState() {
    super.initState();
    teams = [
      TeamCardData(
        name: 'Badgers',
        players: [
          PlayerCardData(name: 'Mimi Colyer', number: '12'),
          PlayerCardData(name: 'Sarah Franklin', number: '7'),
          PlayerCardData(name: 'Carter Booth', number: '3'),
          PlayerCardData(name: 'Anna Smrek', number: '11'),
          PlayerCardData(name: 'Devyn Robinson', number: '6'),
          PlayerCardData(name: 'Julia Orzol', number: '9'),
          PlayerCardData(name: 'Charlie Fuerbringer', number: '5'),
          PlayerCardData(name: 'Carter Booth', number: '10'),
        ],
      ),
      TeamCardData(
        name: 'JV Badgers',
        players: [
          PlayerCardData(name: 'Taylor Smith', number: '5'),
          PlayerCardData(name: 'Morgan Lee', number: '9'),
          PlayerCardData(name: 'Jordan Brown', number: '2'),
          PlayerCardData(name: 'Alexis Turner', number: '4'),
          PlayerCardData(name: 'Ryan Wilson', number: '8'),
          PlayerCardData(name: 'Sydney Davis', number: '1'),
          PlayerCardData(name: 'Sophia Rivera', number: '5'),
        ],
      ),
      TeamCardData(
        name: 'Freshman',
        players: [
          PlayerCardData(name: 'Casey Wilson', number: '1'),
          PlayerCardData(name: 'Riley Garcia', number: '8'),
          PlayerCardData(name: 'Avery Rodriguez', number: '4'),
          PlayerCardData(name: 'Tyler Moore', number: '10'),
          PlayerCardData(name: 'Jordan Lee', number: '11'),
          PlayerCardData(name: 'Morgan Taylor', number: '12'),
          PlayerCardData(name: 'Sydney Anderson', number: '7'),
          PlayerCardData(name: 'Alexis Turner', number: '4'),
        ],
      ),
    ];
  }

  void _showAddTeamModal(BuildContext context) {
    final teamNameController = TextEditingController();
    final List<_AddPlayerField> playerFields = [_AddPlayerField()];

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              child: Container(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Add New Team',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF102A43),
                      ),
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      controller: teamNameController,
                      decoration: InputDecoration(
                        labelText: 'Team Name',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Players',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF102A43),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: playerFields.length + 1,
                        itemBuilder: (context, index) {
                          if (index == playerFields.length) {
                            return Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: TextButton.icon(
                                onPressed: () {
                                  setModalState(() {
                                    playerFields.add(_AddPlayerField());
                                  });
                                },
                                icon: const Icon(Icons.add_rounded),
                                label: const Text('Add Another Player'),
                              ),
                            );
                          }
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller:
                                        playerFields[index].nameController,
                                    decoration: InputDecoration(
                                      labelText: 'Player Name',
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 8,
                                          ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: TextField(
                                    controller:
                                        playerFields[index].numberController,
                                    decoration: InputDecoration(
                                      labelText: '#',
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 8,
                                          ),
                                    ),
                                    keyboardType: TextInputType.number,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Cancel'),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton(
                          onPressed: () {
                            if (teamNameController.text.isNotEmpty) {
                              final newPlayers = <PlayerCardData>[];
                              for (var field in playerFields) {
                                if (field.nameController.text.isNotEmpty &&
                                    field.numberController.text.isNotEmpty) {
                                  newPlayers.add(
                                    PlayerCardData(
                                      name: field.nameController.text,
                                      number: field.numberController.text,
                                    ),
                                  );
                                }
                              }

                              setState(() {
                                teams.add(
                                  TeamCardData(
                                    name: teamNameController.text,
                                    players: newPlayers,
                                  ),
                                );
                              });

                              Navigator.pop(context);
                            }
                          },
                          child: const Text('Create Team'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    const ink = Color(0xFF102A43);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Bump Set Stats',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFEAF4F8), Color(0xFFF4F7FB)],
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            children: [
              const _SectionHeader(title: 'Your Teams', ink: ink),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () => _showAddTeamModal(context),
                icon: const Icon(Icons.add_rounded),
                label: const Text('Add New Team'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6B7280),
                  foregroundColor: Colors.white,
                ),
              ),
              const SizedBox(height: 20),
              ...teams.map(
                (team) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: _TeamCard(
                    team: team,
                    onDelete: () {
                      setState(() {
                        teams.remove(team);
                      });
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class NewGamePage extends StatefulWidget {
  const NewGamePage({
    required this.userTeams,
    required this.leagueTeams,
    required this.onMatchFinished,
    super.key,
  });

  final List<TeamCardData> userTeams;
  final List<TeamCardData> leagueTeams;
  final void Function(MatchHistoryEntry entry) onMatchFinished;

  @override
  State<NewGamePage> createState() => _NewGamePageState();
}

class _NewGamePageState extends State<NewGamePage> {
  TeamCardData? _selectedTeam1;
  TeamCardData? _selectedTeam2;
  final List<PlayerCardData> _selectedPlayers = [];

  @override
  Widget build(BuildContext context) {
    const ink = Color(0xFF102A43);
    const accent = Color(0xFF0E7490);

    bool canStartGame =
        _selectedTeam1 != null && _selectedTeam2 != null && _selectedPlayers.length == 6;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'New Match',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFEAF4F8), Color(0xFFF4F7FB)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                  children: [
                    const _SectionHeader(title: 'Select Teams', ink: ink),
                    const SizedBox(height: 16),
                    Text(
                      'Your Team',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: ink,
                      ),
                    ),
                    const SizedBox(height: 8),
                    DropdownButton<TeamCardData>(
                      value: _selectedTeam1,
                      isExpanded: true,
                      hint: const Text('Select your team'),
                      items: widget.userTeams.map((team) {
                        return DropdownMenuItem(
                          value: team,
                          child: Text(team.name),
                        );
                      }).toList(),
                      onChanged: (team) {
                        setState(() {
                          _selectedTeam1 = team;
                          _selectedPlayers.clear();
                        });
                      },
                      underline: Container(
                        height: 1,
                        color: const Color(0xFFE4E9F2),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Opponent Team',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: ink,
                      ),
                    ),
                    const SizedBox(height: 8),
                    DropdownButton<TeamCardData>(
                      value: _selectedTeam2,
                      isExpanded: true,
                      hint: const Text('Select opponent team'),
                      items: widget.leagueTeams.map((team) {
                        return DropdownMenuItem(
                          value: team,
                          child: Text(team.name),
                        );
                      }).toList(),
                      onChanged: (team) {
                        setState(() {
                          _selectedTeam2 = team;
                          _selectedPlayers.clear();
                        });
                      },
                      underline: Container(
                        height: 1,
                        color: const Color(0xFFE4E9F2),
                      ),
                    ),
                    const SizedBox(height: 32),
                    if (_selectedTeam1 != null && _selectedTeam2 != null) ...[
                      const _SectionHeader(
                        title: 'Select Players on Court (6)',
                        ink: ink,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Selected: ${_selectedPlayers.length}/6 players from ${_selectedTeam1!.name}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: _selectedPlayers.length == 6
                              ? accent
                              : const Color(0xFF52606D),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _selectedTeam1!.players.map((player) {
                          final isSelected = _selectedPlayers.contains(player);
                          final selectionIndex = isSelected
                              ? _selectedPlayers.indexOf(player) + 1
                              : null;
                          return GestureDetector(
                            onTap: _selectedPlayers.length < 6 || isSelected
                                ? () {
                                    setState(() {
                                      if (isSelected) {
                                        _selectedPlayers.remove(player);
                                      } else {
                                        _selectedPlayers.add(player);
                                      }
                                    });
                                  }
                                : null,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? accent.withValues(alpha: 0.15)
                                    : const Color(0xFFF2F7FA),
                                border: Border.all(
                                  color: isSelected
                                      ? accent
                                      : const Color(0xFFE4E9F2),
                                  width: isSelected ? 2 : 1,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (isSelected)
                                    Container(
                                      margin: const EdgeInsets.only(right: 8),
                                      width: 24,
                                      height: 24,
                                      decoration: BoxDecoration(
                                        color: accent,
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Center(
                                        child: Text(
                                          '$selectionIndex',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w700,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                    ),
                                  Text(
                                    '${player.name} #${player.number}',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: isSelected ? accent : ink,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  border: Border(
                    top: BorderSide(color: Color(0xFFE4E9F2), width: 1),
                  ),
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: canStartGame
                        ? () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => GamePage(
                                  team1: _selectedTeam1!,
                                  team2: _selectedTeam2!,
                                  team1Players: _selectedPlayers.toList(),
                                    onMatchFinished: widget.onMatchFinished,
                                ),
                              ),
                            );
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: accent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      disabledBackgroundColor: const Color(0xFFC5D3DD),
                      disabledForegroundColor: Colors.white,
                    ),
                    child: const Text(
                      'Start Match',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class GamePage extends StatefulWidget {
  const GamePage({
    required this.team1,
    required this.team2,
    required this.team1Players,
    required this.onMatchFinished,
    super.key,
  });

  final TeamCardData team1;
  final TeamCardData team2;
  final List<PlayerCardData> team1Players;
  final void Function(MatchHistoryEntry entry) onMatchFinished;

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  late int _team1Score;
  late int _team2Score;
  late int _currentSet;
  late int _team1Sets;
  late int _team2Sets;
  late List<SetScore> _setScores;
  late Map<PlayerCardData, PlayerStats> _allPlayerStats;
  late List<PlayerCardData> _onCourtPlayers;
  late List<PlayerCardData> _benchPlayers;

  @override
  void initState() {
    super.initState();
    _team1Score = 0;
    _team2Score = 0;
    _currentSet = 1;
    _team1Sets = 0;
    _team2Sets = 0;
    _setScores = [];

    // Initialize stats for all team 1 players
    _allPlayerStats = {};
    for (var player in widget.team1.players) {
      _allPlayerStats[player] = PlayerStats(player: player);
    }

    // Track players on court
    _onCourtPlayers = widget.team1Players.toList();

    // Calculate bench players (all team 1 players not on court)
    _benchPlayers = widget.team1.players
      .where((player) => !_onCourtPlayers.contains(player))
      .toList();
  }

  bool get _isSetOver {
    if (_team1Score >= 25 && _team1Score - _team2Score >= 2) {
      return true;
    }
    if (_team2Score >= 25 && _team2Score - _team1Score >= 2) {
      return true;
    }
    return false;
  }

  bool get _isMatchOver {
    return _team1Sets >= 3 || _team2Sets >= 3;
  }

  bool get _isMatchOverAfterThisSet {
    int team1SetsAfter = _team1Sets + (_team1Score > _team2Score ? 1 : 0);
    int team2SetsAfter = _team2Sets + (_team2Score > _team1Score ? 1 : 0);
    return team1SetsAfter >= 3 || team2SetsAfter >= 3;
  }

  void _startNextSet() {
    // Increment set wins
    if (_team1Score > _team2Score) {
      _team1Sets++;
    } else {
      _team2Sets++;
    }
    _setScores.add(SetScore(team1Score: _team1Score, team2Score: _team2Score));
    
    // Check if match is over after incrementing sets
    if (_team1Sets >= 3 || _team2Sets >= 3) {
      _endGame();
      return;
    }
    
    // Start new set
    setState(() {
      _team1Score = 0;
      _team2Score = 0;
      _currentSet++;
    });
  }

  void _endGame() {
    // Show top-right toast and return to main page
    final historyEntry = MatchHistoryEntry(
      team1Name: widget.team1.name,
      team2Name: widget.team2.name,
      completedAt: DateTime.now(),
      team1Sets: _team1Sets,
      team2Sets: _team2Sets,
      setScores: List<SetScore>.from(_setScores),
      playerStats: _allPlayerStats.values
          .map(
            (stats) => RecordedPlayerStats(
              name: stats.player.name,
              number: stats.player.number,
              kills: stats.kills,
              blocks: stats.blocks,
              assists: stats.assists,
              digs: stats.digs,
            ),
          )
          .toList(),
    );
    widget.onMatchFinished(historyEntry);
    Future.delayed(const Duration(milliseconds: 800), () {
      Navigator.popUntil(context, (route) => route.isFirst);
    });
  }

  void _showSubstitutionModal(int playerIndex) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Select Substitute',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF102A43),
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: _benchPlayers.length,
                    itemBuilder: (context, index) {
                      final player = _benchPlayers[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                                final playerComingOut = _onCourtPlayers[playerIndex];
                                _benchPlayers.add(playerComingOut);
                                _onCourtPlayers[playerIndex] = player;
                              _benchPlayers.removeAt(index);
                            });
                            Navigator.pop(context);
                          },
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF2F7FA),
                              border: Border.all(
                                color: const Color(0xFFE4E9F2),
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              '${player.name} #${player.number}',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF102A43),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancel'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    const accent = Color(0xFF0E7490);
    const ink = Color(0xFF102A43);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${widget.team1.name} vs ${widget.team2.name}',
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: Column(
        children: [
          // Score Card
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x140B1F33),
                  blurRadius: 24,
                  offset: Offset(0, 12),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Team 1 Score
                    Expanded(
                      child: Column(
                        children: [
                          Text(
                            widget.team1.name,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: ink,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            '$_team1Score',
                            style: const TextStyle(
                              fontSize: 48,
                              fontWeight: FontWeight.w900,
                              color: accent,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ElevatedButton(
                                onPressed: _isSetOver || _isMatchOver
                                    ? null
                                    : () {
                                        setState(() => _team1Score++);
                                      },
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 8,
                                  ),
                                  backgroundColor: accent,
                                  foregroundColor: Colors.white,
                                ),
                                child: const Text('+'),
                              ),
                              const SizedBox(width: 8),
                              ElevatedButton(
                                onPressed: _isSetOver || _isMatchOver || _team1Score == 0
                                    ? null
                                    : () {
                                        setState(() => _team1Score--);
                                      },
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 8,
                                  ),
                                  backgroundColor: Colors.grey,
                                  foregroundColor: Colors.white,
                                ),
                                child: const Text('-'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    // Team 2 Score
                    Expanded(
                      child: Column(
                        children: [
                          Text(
                            widget.team2.name,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: ink,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            '$_team2Score',
                            style: const TextStyle(
                              fontSize: 48,
                              fontWeight: FontWeight.w900,
                              color: Color(0xFF6366F1),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ElevatedButton(
                                onPressed: _isSetOver || _isMatchOver
                                    ? null
                                    : () {
                                        setState(() => _team2Score++);
                                      },
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 8,
                                  ),
                                  backgroundColor: const Color(0xFF6366F1),
                                  foregroundColor: Colors.white,
                                ),
                                child: const Text('+'),
                              ),
                              const SizedBox(width: 8),
                              ElevatedButton(
                                onPressed: _isSetOver || _isMatchOver || _team2Score == 0
                                    ? null
                                    : () {
                                        setState(() => _team2Score--);
                                      },
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 8,
                                  ),
                                  backgroundColor: Colors.grey,
                                  foregroundColor: Colors.white,
                                ),
                                child: const Text('-'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                if (_isSetOver)
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: accent.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            _isMatchOver
                              ? '${_team1Sets > _team2Sets ? widget.team1.name : widget.team2.name} won.'
                              : 'Set $_currentSet Over! ${_team1Score > _team2Score ? widget.team1.name : widget.team2.name} wins the set!',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: accent,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: _isMatchOver ? _endGame : _startNextSet,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: accent,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 12),
                              ),
                              child: Text(_isMatchOverAfterThisSet ? 'Save Game' : 'Start Set ${_currentSet + 1}'),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          // Players Stats Table
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Text(
                      'On Court Stats',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: ink,
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFE4E9F2)),
                    ),
                    child: Column(
                      children: [
                        // Header
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: const BoxDecoration(
                            border: Border(
                              bottom: BorderSide(color: Color(0xFFE4E9F2)),
                            ),
                          ),
                          child: Row(
                            children: [
                              const Expanded(
                                flex: 2,
                                child: Text(
                                  'Player',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: ink,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Center(
                                  child: Text(
                                    'Kills',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: ink,
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Center(
                                  child: Text(
                                    'Blocks',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: ink,
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Center(
                                  child: Text(
                                    'Assists',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: ink,
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Center(
                                  child: Text(
                                    'Digs',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: ink,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Player rows
                        ..._onCourtPlayers.asMap().entries.map((entry) {
                          int index = entry.key;
                          PlayerCardData player = entry.value;
                          PlayerStats stats = _allPlayerStats[player]!;
                          return _PlayerStatsRow(
                            playerStats: stats,
                            onPlayerTap: () =>
                                _showSubstitutionModal(index),
                            onKillsChanged: (newValue) {
                              setState(() {
                                stats.kills = newValue;
                              });
                            },
                            onBlocksChanged: (newValue) {
                              setState(() {
                                stats.blocks = newValue;
                              });
                            },
                            onAssistsChanged: (newValue) {
                              setState(() {
                                stats.assists = newValue;
                              });
                            },
                            onDigsChanged: (newValue) {
                              setState(() {
                                stats.digs = newValue;
                              });
                            },
                          );
                        }),
                      ],
                    ),
                  ),
                  if (_setScores.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Set Scores',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: ink,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: const Color(0xFFE4E9F2)),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      flex: 2,
                                      child: Text(
                                        'Team',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                          color: ink,
                                        ),
                                      ),
                                    ),
                                    ..._setScores.asMap().entries.map((e) {
                                      return Expanded(
                                        child: Center(
                                          child: Text(
                                            'Set ${e.key + 1}',
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w700,
                                              color: ink,
                                            ),
                                          ),
                                        ),
                                      );
                                    }),
                                  ],
                                ),
                                const Divider(color: Color(0xFFE4E9F2)),
                                Row(
                                  children: [
                                    Expanded(
                                      flex: 2,
                                      child: Text(
                                        widget.team1.name,
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: ink,
                                        ),
                                      ),
                                    ),
                                    ..._setScores.map((score) {
                                      return Expanded(
                                        child: Center(
                                          child: Text(
                                            '${score.team1Score}',
                                            style: const TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ),
                                      );
                                    }),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Expanded(
                                      flex: 2,
                                      child: Text(
                                        widget.team2.name,
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: ink,
                                        ),
                                      ),
                                    ),
                                    ..._setScores.map((score) {
                                      return Expanded(
                                        child: Center(
                                          child: Text(
                                            '${score.team2Score}',
                                            style: const TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ),
                                      );
                                    }),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class HistoryPage extends StatelessWidget {
  const HistoryPage({
    required this.entries,
    required this.onViewDetails,
    super.key,
  });

  final List<MatchHistoryEntry> entries;
  final void Function(MatchHistoryEntry entry) onViewDetails;

  @override
  Widget build(BuildContext context) {
    const ink = Color(0xFF102A43);
    const accent = Color(0xFF0E7490);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Match History',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFEAF4F8), Color(0xFFF4F7FB)],
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            children: [
              const _SectionHeader(title: 'Previous Matches', ink: ink),
              const SizedBox(height: 16),
              if (entries.isEmpty)
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: const Color(0xFFE4E9F2)),
                  ),
                  child: const Text(
                    'No completed matches yet.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF52606D),
                    ),
                  ),
                )
              else
                ...entries.map(
                  (entry) => Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: const Color(0xFFE4E9F2)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      entry.matchupLabel,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w800,
                                        color: ink,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      entry.dateLabel,
                                      style: const TextStyle(
                                        color: Color(0xFF52606D),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: accent.withValues(alpha: 0.10),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  entry.setScoreLabel,
                                  style: TextStyle(
                                    color: entry.team1Sets > entry.team2Sets
                                        ? const Color(0xFF4CAF50)
                                        : const Color(0xFFF44336),
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () => onViewDetails(entry),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: accent,
                                foregroundColor: Colors.white,
                              ),
                              child: const Text('View Details'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class MatchDetailsPage extends StatelessWidget {
  const MatchDetailsPage({required this.entry, super.key});

  final MatchHistoryEntry entry;

  @override
  Widget build(BuildContext context) {
    const ink = Color(0xFF102A43);
    const accent = Color(0xFF0E7490);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Match Details',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: const Color(0xFFE4E9F2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    entry.matchupLabel,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: ink,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    entry.dateLabel,
                    style: const TextStyle(color: Color(0xFF52606D)),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Final score: ${entry.setScoreLabel}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: accent,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Player Stats',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: ink,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE4E9F2)),
              ),
              child: Column(
                children: [
                  _ReadOnlyStatsHeader(),
                  ...entry.playerStats.map(
                    (stats) => _ReadOnlyStatsRow(stats: stats),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Set Breakdown',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: ink,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE4E9F2)),
              ),
              child: Column(
                children: entry.setScores.asMap().entries.map((e) {
                  return Padding(
                    padding: EdgeInsets.only(bottom: e.key == entry.setScores.length - 1 ? 0 : 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Set ${e.key + 1}',
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            color: ink,
                          ),
                        ),
                        Text('${e.value.team1Score}-${e.value.team2Score}'),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReadOnlyStatsHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const ink = Color(0xFF102A43);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color(0xFFE4E9F2)),
        ),
      ),
      child: Row(
        children: const [
          Expanded(
            flex: 2,
            child: Text(
              'Player',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: ink),
            ),
          ),
          Expanded(child: Center(child: Text('Kills', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: ink)))),
          Expanded(child: Center(child: Text('Blocks', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: ink)))),
          Expanded(child: Center(child: Text('Assists', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: ink)))),
          Expanded(child: Center(child: Text('Digs', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: ink)))),
        ],
      ),
    );
  }
}

class _ReadOnlyStatsRow extends StatelessWidget {
  const _ReadOnlyStatsRow({required this.stats});

  final RecordedPlayerStats stats;

  @override
  Widget build(BuildContext context) {
    const ink = Color(0xFF102A43);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color(0xFFE4E9F2)),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  stats.name,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: ink,
                  ),
                ),
                Text(
                  '#${stats.number}',
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF52606D),
                  ),
                ),
              ],
            ),
          ),
          Expanded(child: Center(child: Text('${stats.kills}', style: const TextStyle(fontWeight: FontWeight.w700)))),
          Expanded(child: Center(child: Text('${stats.blocks}', style: const TextStyle(fontWeight: FontWeight.w700)))),
          Expanded(child: Center(child: Text('${stats.assists}', style: const TextStyle(fontWeight: FontWeight.w700)))),
          Expanded(child: Center(child: Text('${stats.digs}', style: const TextStyle(fontWeight: FontWeight.w700)))),
        ],
      ),
    );
  }
}

class MatchHistoryEntry {
  MatchHistoryEntry({
    required this.team1Name,
    required this.team2Name,
    required this.completedAt,
    required this.team1Sets,
    required this.team2Sets,
    required this.setScores,
    required this.playerStats,
  });

  final String team1Name;
  final String team2Name;
  final DateTime completedAt;
  final int team1Sets;
  final int team2Sets;
  final List<SetScore> setScores;
  final List<RecordedPlayerStats> playerStats;

  String get matchupLabel => '$team1Name vs $team2Name';

  String get setScoreLabel => '$team1Sets-$team2Sets';

  String get winnerName => team1Sets > team2Sets ? team1Name : team2Name;

  String get dateLabel {
    final month = completedAt.month.toString().padLeft(2, '0');
    final day = completedAt.day.toString().padLeft(2, '0');
    return '$month/$day/${completedAt.year}';
  }
}

class RecordedPlayerStats {
  RecordedPlayerStats({
    required this.name,
    required this.number,
    required this.kills,
    required this.blocks,
    required this.assists,
    required this.digs,
  });

  final String name;
  final String number;
  final int kills;
  final int blocks;
  final int assists;
  final int digs;
}

class SetScore {
  SetScore({required this.team1Score, required this.team2Score});
  int team1Score;
  int team2Score;
}

class PlayerStats {
  PlayerStats({required this.player});

  PlayerCardData player;
  int kills = 0;
  int blocks = 0;
  int assists = 0;
  int digs = 0;
}

class _PlayerStatsRow extends StatelessWidget {
  const _PlayerStatsRow({
    required this.playerStats,
    required this.onPlayerTap,
    required this.onKillsChanged,
    required this.onBlocksChanged,
    required this.onAssistsChanged,
    required this.onDigsChanged,
  });

  final PlayerStats playerStats;
  final VoidCallback onPlayerTap;
  final Function(int) onKillsChanged;
  final Function(int) onBlocksChanged;
  final Function(int) onAssistsChanged;
  final Function(int) onDigsChanged;

  @override
  Widget build(BuildContext context) {
    const ink = Color(0xFF102A43);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color(0xFFE4E9F2)),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: GestureDetector(
              onTap: onPlayerTap,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    playerStats.player.name,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: ink,
                    ),
                  ),
                  Text(
                    '#${playerStats.player.number}',
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF52606D),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: _StatColumn(
              value: playerStats.kills,
              onIncrement: () => onKillsChanged(playerStats.kills + 1),
              onDecrement: playerStats.kills > 0
                  ? () => onKillsChanged(playerStats.kills - 1)
                  : null,
            ),
          ),
          Expanded(
            child: _StatColumn(
              value: playerStats.blocks,
              onIncrement: () => onBlocksChanged(playerStats.blocks + 1),
              onDecrement: playerStats.blocks > 0
                  ? () => onBlocksChanged(playerStats.blocks - 1)
                  : null,
            ),
          ),
          Expanded(
            child: _StatColumn(
              value: playerStats.assists,
              onIncrement: () => onAssistsChanged(playerStats.assists + 1),
              onDecrement: playerStats.assists > 0
                  ? () => onAssistsChanged(playerStats.assists - 1)
                  : null,
            ),
          ),
          Expanded(
            child: _StatColumn(
              value: playerStats.digs,
              onIncrement: () => onDigsChanged(playerStats.digs + 1),
              onDecrement: playerStats.digs > 0
                  ? () => onDigsChanged(playerStats.digs - 1)
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatColumn extends StatelessWidget {
  const _StatColumn({
    required this.value,
    required this.onIncrement,
    required this.onDecrement,
  });

  final int value;
  final VoidCallback onIncrement;
  final VoidCallback? onDecrement;

  @override
  Widget build(BuildContext context) {
    const accent = Color(0xFF0E7490);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '$value',
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: accent,
          ),
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: onIncrement,
              child: Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: accent,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Center(
                  child: Text(
                    '+',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 4),
            GestureDetector(
              onTap: onDecrement,
              child: Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: onDecrement != null
                      ? const Color(0xFF6B7280)
                      : const Color(0xFFD1D5DB),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Center(
                  child: Text(
                    '-',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.ink});

  final String title;
  final Color ink;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: ink),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.accent, required this.ink});

  final Color accent;
  final Color ink;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: const [
          BoxShadow(
            color: Color(0x140B1F33),
            blurRadius: 24,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12),
          Text(
            'Good evening, Coach',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: ink,
              fontWeight: FontWeight.w900,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _MatchCard extends StatelessWidget {
  const _MatchCard({required this.match});

  final _MatchCardData match;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE4E9F2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFF0E7490).withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.sports_volleyball_rounded,
                  color: Color(0xFF0E7490),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      match.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF102A43),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      match.subtitle,
                      style: const TextStyle(color: Color(0xFF52606D)),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Text(
                match.score,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF102A43),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MatchCardData {
  const _MatchCardData({
    required this.title,
    required this.subtitle,
    required this.score,
    required this.status,
  });

  final String title;
  final String subtitle;
  final String score;
  final String status;
}

class _TeamCard extends StatefulWidget {
  const _TeamCard({required this.team, this.onDelete});

  final TeamCardData team;
  final VoidCallback? onDelete;

  @override
  State<_TeamCard> createState() => _TeamCardState();
}

class _TeamCardState extends State<_TeamCard> {
  void _showEditTeamModal(BuildContext context) {
    final teamNameController = TextEditingController(text: widget.team.name);

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              child: Container(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Edit Team',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF102A43),
                      ),
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      controller: teamNameController,
                      decoration: InputDecoration(
                        labelText: 'Team Name',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                            showDialog(
                              context: context,
                              builder: (confirmContext) {
                                return AlertDialog(
                                  title: const Text('Delete Team'),
                                  content: Text(
                                    'Are you sure you want to delete ${widget.team.name}?',
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(confirmContext),
                                      child: const Text('Cancel'),
                                    ),
                                    ElevatedButton(
                                      onPressed: () {
                                        widget.onDelete?.call();
                                        Navigator.pop(confirmContext);
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.red,
                                        foregroundColor: Colors.white,
                                      ),
                                      child: const Text('Delete'),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                          ),
                          child: const Text('Delete'),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              widget.team.name = teamNameController.text.trim();
                            });
                            Navigator.pop(context);
                          },
                          child: const Text('Save'),
                        ),
                        const SizedBox(width: 12),
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Close'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showAddPlayerModal(BuildContext context, Function? onPlayerAdded) {
    final nameController = TextEditingController();
    final numberController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Add New Player',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF102A43),
                  ),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    labelText: 'Player Name',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: numberController,
                  decoration: InputDecoration(
                    labelText: 'Jersey Number',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: () {
                        if (nameController.text.isNotEmpty &&
                            numberController.text.isNotEmpty) {
                          widget.team.players.add(
                            PlayerCardData(
                              name: nameController.text,
                              number: numberController.text,
                            ),
                          );
                          onPlayerAdded?.call();
                          Navigator.pop(context);
                        }
                      },
                      child: const Text('Add Player'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showPlayersModal(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              child: Container(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${widget.team.name} Team Players',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF102A43),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: () => _showAddPlayerModal(context, () {
                        setModalState(() {});
                      }),
                      icon: const Icon(Icons.add_rounded),
                      label: const Text('Add New Player'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0E7490),
                        foregroundColor: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: ListView.builder(
                        itemCount: widget.team.players.length,
                        itemBuilder: (context, index) {
                          return _PlayerCard(
                            player: widget.team.players[index],
                            onDelete: (player) {
                              setModalState(() {
                                widget.team.players.remove(player);
                              });
                              setState(() {});
                            },
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Close'),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE4E9F2)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.team.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF102A43),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${widget.team.playerCount} players',
                  style: const TextStyle(color: Color(0xFF52606D)),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          ElevatedButton(
            onPressed: () => _showPlayersModal(context),
            child: const Text('View Players'),
          ),
          const SizedBox(width: 12),
          IconButton(
            onPressed: () => _showEditTeamModal(context),
            icon: const Icon(
              Icons.settings_rounded,
              color: Color(0xFF0E7490),
              size: 24,
            ),
          ),
        ],
      ),
    );
  }
}

class TeamCardData {
  TeamCardData({
    required this.name,
    required this.players,
  });

  String name;
  final List<PlayerCardData> players;

  int get playerCount => players.length;
}

class _AddPlayerField {
  _AddPlayerField() {
    nameController = TextEditingController();
    numberController = TextEditingController();
  }

  late TextEditingController nameController;
  late TextEditingController numberController;
}

class PlayerCardData {
  PlayerCardData({required this.name, required this.number});

  String name;
  String number;
}

class _PlayerCard extends StatefulWidget {
  const _PlayerCard({required this.player, this.onDelete});

  final PlayerCardData player;
  final Function(PlayerCardData)? onDelete;

  @override
  State<_PlayerCard> createState() => _PlayerCardState();
}

class _PlayerCardState extends State<_PlayerCard> {
  late TextEditingController _nameController;
  late TextEditingController _numberController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.player.name);
    _numberController = TextEditingController(text: widget.player.number);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _numberController.dispose();
    super.dispose();
  }

  void _showEditModal(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Edit Player',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF102A43),
                  ),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: 'Player Name',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _numberController,
                  decoration: InputDecoration(
                    labelText: 'Jersey Number',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton(
                      onPressed: () => _showDeleteConfirmation(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Delete'),
                    ),
                    Row(
                      children: [
                        TextButton(
                          onPressed: () {
                            _nameController.text = widget.player.name;
                            _numberController.text = widget.player.number;
                            Navigator.pop(context);
                          },
                          child: const Text('Cancel'),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              widget.player.name = _nameController.text;
                              widget.player.number = _numberController.text;
                            });
                            Navigator.pop(context);
                          },
                          child: const Text('Save'),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Player'),
          content: Text(
            'Are you sure you want to delete ${widget.player.name}?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                widget.onDelete?.call(widget.player);
                Navigator.pop(context);
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F7FA),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE4E9F2)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.player.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF102A43),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Jersey #${widget.player.number}',
                  style: const TextStyle(
                    color: Color(0xFF52606D),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          ElevatedButton(
            onPressed: () => _showEditModal(context),
            child: const Text('Edit'),
          ),
        ],
      ),
    );
  }
}
