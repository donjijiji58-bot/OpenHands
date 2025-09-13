import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_theme.dart';

/// Página de rankings y leaderboards
class RankingsPage extends ConsumerStatefulWidget {
  const RankingsPage({super.key});

  @override
  ConsumerState<RankingsPage> createState() => _RankingsPageState();
}

class _RankingsPageState extends ConsumerState<RankingsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rankings'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Global'),
            Tab(text: 'Mi Isla'),
            Tab(text: 'Amigos'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildGlobalRanking(),
          _buildIslandRanking(),
          _buildFriendsRanking(),
        ],
      ),
    );
  }

  Widget _buildGlobalRanking() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Podio de los 3 primeros
          _buildPodium(),
          
          const SizedBox(height: 24),
          
          // Lista del resto de usuarios
          _buildRankingList(startPosition: 4),
        ],
      ),
    );
  }

  Widget _buildIslandRanking() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Selector de isla
          _buildIslandSelector(),
          
          const SizedBox(height: 16),
          
          // Podio de la isla
          _buildPodium(islandSpecific: true),
          
          const SizedBox(height: 24),
          
          // Lista del resto de usuarios de la isla
          _buildRankingList(startPosition: 4, islandSpecific: true),
        ],
      ),
    );
  }

  Widget _buildFriendsRanking() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Tu posición entre amigos
          _buildUserPosition(),
          
          const SizedBox(height: 24),
          
          // Lista de amigos
          _buildRankingList(friendsOnly: true),
        ],
      ),
    );
  }

  Widget _buildPodium({bool islandSpecific = false}) {
    final topUsers = [
      {
        'name': 'Carlos M.',
        'points': 25420,
        'avatar': 'C',
        'island': 'Gran Canaria',
        'territories': 45,
      },
      {
        'name': 'Ana R.',
        'points': 23150,
        'avatar': 'A',
        'island': 'Tenerife',
        'territories': 38,
      },
      {
        'name': 'Miguel S.',
        'points': 21890,
        'avatar': 'M',
        'island': 'Lanzarote',
        'territories': 42,
      },
    ];

    return Container(
      height: 200,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Segundo lugar
          Expanded(
            child: _buildPodiumPosition(
              user: topUsers[1],
              position: 2,
              height: 120,
              color: AppColors.silver,
            ),
          ),
          
          // Primer lugar
          Expanded(
            child: _buildPodiumPosition(
              user: topUsers[0],
              position: 1,
              height: 160,
              color: AppColors.gold,
            ),
          ),
          
          // Tercer lugar
          Expanded(
            child: _buildPodiumPosition(
              user: topUsers[2],
              position: 3,
              height: 100,
              color: AppColors.bronze,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPodiumPosition({
    required Map<String, dynamic> user,
    required int position,
    required double height,
    required Color color,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        // Avatar y corona
        Stack(
          alignment: Alignment.topCenter,
          children: [
            CircleAvatar(
              radius: 25,
              backgroundColor: color,
              child: Text(
                user['avatar'],
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: AppColors.backgroundPrimary,
                ),
              ),
            ),
            if (position == 1)
              Positioned(
                top: -8,
                child: Icon(
                  Icons.emoji_events,
                  color: AppColors.gold,
                  size: 20,
                ),
              ),
          ],
        ),
        
        const SizedBox(height: 8),
        
        // Nombre
        Text(
          user['name'],
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
          textAlign: TextAlign.center,
        ),
        
        // Puntos
        Text(
          '${user['points']} pts',
          style: TextStyle(
            fontSize: 10,
            color: color,
            fontWeight: FontWeight.w600,
          ),
        ),
        
        const SizedBox(height: 8),
        
        // Podio
        Container(
          height: height,
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(8),
            ),
            border: Border.all(color: color),
          ),
          child: Center(
            child: Text(
              '$position',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildIslandSelector() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.neutralGray,
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButton<String>(
        value: 'Gran Canaria',
        isExpanded: true,
        underline: const SizedBox.shrink(),
        items: const [
          DropdownMenuItem(value: 'Gran Canaria', child: Text('Gran Canaria')),
          DropdownMenuItem(value: 'Tenerife', child: Text('Tenerife')),
          DropdownMenuItem(value: 'Lanzarote', child: Text('Lanzarote')),
          DropdownMenuItem(value: 'Fuerteventura', child: Text('Fuerteventura')),
          DropdownMenuItem(value: 'La Palma', child: Text('La Palma')),
          DropdownMenuItem(value: 'La Gomera', child: Text('La Gomera')),
          DropdownMenuItem(value: 'El Hierro', child: Text('El Hierro')),
        ],
        onChanged: (value) {
          // TODO: Cambiar isla seleccionada
        },
      ),
    );
  }

  Widget _buildUserPosition() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.cardDecoration.copyWith(
        color: AppColors.primaryBlue.withOpacity(0.1),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: AppColors.primaryBlue,
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Text(
                'TÚ',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.backgroundPrimary,
                ),
              ),
            ),
          ),
          
          const SizedBox(width: 16),
          
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Tu posición',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
                const Text(
                  '#7 entre tus amigos',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          
          const Text(
            '15,420 pts',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryBlue,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRankingList({
    int startPosition = 1,
    bool islandSpecific = false,
    bool friendsOnly = false,
  }) {
    final users = List.generate(20, (index) {
      final position = startPosition + index;
      return {
        'name': 'Usuario ${position}',
        'points': 20000 - (position * 500),
        'avatar': 'U${position}',
        'island': ['Gran Canaria', 'Tenerife', 'Lanzarote'][index % 3],
        'territories': 30 - index,
        'isFriend': friendsOnly || index % 3 == 0,
      };
    });

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: users.length,
      itemBuilder: (context, index) {
        final user = users[index];
        final position = startPosition + index;
        
        return _buildRankingItem(
          position: position,
          user: user,
          isCurrentUser: position == 7, // Simular que el usuario está en posición 7
        );
      },
    );
  }

  Widget _buildRankingItem({
    required int position,
    required Map<String, dynamic> user,
    bool isCurrentUser = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.cardDecoration.copyWith(
        color: isCurrentUser 
            ? AppColors.primaryBlue.withOpacity(0.1)
            : AppColors.backgroundPrimary,
        border: isCurrentUser
            ? Border.all(color: AppColors.primaryBlue, width: 2)
            : Border.all(color: AppColors.borderGray),
      ),
      child: Row(
        children: [
          // Posición
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: _getPositionColor(position).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                '$position',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: _getPositionColor(position),
                ),
              ),
            ),
          ),
          
          const SizedBox(width: 16),
          
          // Avatar
          CircleAvatar(
            radius: 20,
            backgroundColor: isCurrentUser ? AppColors.primaryBlue : AppColors.textSecondary,
            child: Text(
              isCurrentUser ? 'TÚ' : user['avatar'].toString().substring(0, 1),
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.backgroundPrimary,
              ),
            ),
          ),
          
          const SizedBox(width: 16),
          
          // Información del usuario
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      isCurrentUser ? 'Tú' : user['name'],
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: isCurrentUser ? AppColors.primaryBlue : AppColors.textPrimary,
                      ),
                    ),
                    if (user['isFriend'] && !isCurrentUser) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.success.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          'Amigo',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                            color: AppColors.success,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                Text(
                  '${user['island']} • ${user['territories']} territorios',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          
          // Puntos
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${user['points']}',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: isCurrentUser ? AppColors.primaryBlue : AppColors.textPrimary,
                ),
              ),
              const Text(
                'puntos',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getPositionColor(int position) {
    switch (position) {
      case 1:
        return AppColors.gold;
      case 2:
        return AppColors.silver;
      case 3:
        return AppColors.bronze;
      default:
        return AppColors.textSecondary;
    }
  }
}