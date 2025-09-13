import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_theme.dart';

/// Página social con clanes, eventos y chat
class SocialPage extends ConsumerWidget {
  const SocialPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Social'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.group), text: 'Clanes'),
              Tab(icon: Icon(Icons.event), text: 'Eventos'),
              Tab(icon: Icon(Icons.chat), text: 'Chat'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            ClansTab(),
            EventsTab(),
            ChatTab(),
          ],
        ),
      ),
    );
  }
}

/// Tab de clanes
class ClansTab extends StatelessWidget {
  const ClansTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Mi clan actual
          _buildMyClan(context),
          
          const SizedBox(height: 24),
          
          // Clanes recomendados
          _buildRecommendedClans(context),
          
          const SizedBox(height: 24),
          
          // Crear clan
          _buildCreateClanButton(context),
        ],
      ),
    );
  }

  Widget _buildMyClan(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: AppTheme.cardDecoration.copyWith(
        gradient: AppColors.gradientPrimary,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: AppColors.backgroundPrimary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.shield,
                  color: AppColors.primaryBlue,
                  size: 24,
                ),
              ),
              
              const SizedBox(width: 16),
              
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Runners Canarios',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: AppColors.backgroundPrimary,
                      ),
                    ),
                    Text(
                      'Nivel 12 • 45 miembros',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.backgroundPrimary.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ),
              
              IconButton(
                onPressed: () {
                  // TODO: Ver detalles del clan
                },
                icon: const Icon(
                  Icons.arrow_forward_ios,
                  color: AppColors.backgroundPrimary,
                  size: 16,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 16),
          
          // Estadísticas del clan
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildClanStat('Territorios', '127', Icons.flag),
              _buildClanStat('Puntos', '89.2K', Icons.stars),
              _buildClanStat('Ranking', '#3', Icons.leaderboard),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildClanStat(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(
          icon,
          color: AppColors.backgroundPrimary,
          size: 20,
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.backgroundPrimary,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: AppColors.backgroundPrimary.withOpacity(0.8),
          ),
        ),
      ],
    );
  }

  Widget _buildRecommendedClans(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Clanes Recomendados',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        
        const SizedBox(height: 16),
        
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 3,
          itemBuilder: (context, index) {
            return _buildClanItem(context, index);
          },
        ),
      ],
    );
  }

  Widget _buildClanItem(BuildContext context, int index) {
    final clans = [
      {
        'name': 'Ciclistas GC',
        'members': 32,
        'level': 8,
        'description': 'Grupo de ciclistas de Gran Canaria',
        'icon': Icons.directions_bike,
        'color': AppColors.cycling,
      },
      {
        'name': 'Trail Runners',
        'members': 28,
        'level': 10,
        'description': 'Amantes del trail running en Canarias',
        'icon': Icons.terrain,
        'color': AppColors.running,
      },
      {
        'name': 'Fitness Tenerife',
        'members': 41,
        'level': 15,
        'description': 'Comunidad fitness de Tenerife',
        'icon': Icons.fitness_center,
        'color': AppColors.hybrid,
      },
    ];

    final clan = clans[index];

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.cardDecoration,
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: (clan['color'] as Color).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              clan['icon'] as IconData,
              color: clan['color'] as Color,
              size: 24,
            ),
          ),
          
          const SizedBox(width: 16),
          
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  clan['name'] as String,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  clan['description'] as String,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Nivel ${clan['level']} • ${clan['members']} miembros',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          
          ElevatedButton(
            onPressed: () {
              // TODO: Unirse al clan
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: clan['color'] as Color,
              minimumSize: const Size(80, 36),
            ),
            child: const Text('Unirse'),
          ),
        ],
      ),
    );
  }

  Widget _buildCreateClanButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: () {
          // TODO: Crear nuevo clan
        },
        icon: const Icon(Icons.add),
        label: const Text('Crear Nuevo Clan'),
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.all(16),
        ),
      ),
    );
  }
}

/// Tab de eventos
class EventsTab extends StatelessWidget {
  const EventsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Eventos próximos
          _buildUpcomingEvents(context),
          
          const SizedBox(height: 24),
          
          // Crear evento
          _buildCreateEventButton(context),
        ],
      ),
    );
  }

  Widget _buildUpcomingEvents(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Próximos Eventos',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        
        const SizedBox(height: 16),
        
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 4,
          itemBuilder: (context, index) {
            return _buildEventItem(context, index);
          },
        ),
      ],
    );
  }

  Widget _buildEventItem(BuildContext context, int index) {
    final events = [
      {
        'title': 'Conquista Masiva - Vegueta',
        'date': 'Sábado 16 Dic',
        'time': '09:00',
        'participants': 23,
        'type': 'Conquista',
        'icon': Icons.flag,
        'color': AppColors.primaryBlue,
      },
      {
        'title': 'Ruta Ciclista - Las Canteras',
        'date': 'Domingo 17 Dic',
        'time': '08:00',
        'participants': 15,
        'type': 'Ciclismo',
        'icon': Icons.directions_bike,
        'color': AppColors.cycling,
      },
      {
        'title': 'Trail Running - Bandama',
        'date': 'Sábado 23 Dic',
        'time': '07:30',
        'participants': 31,
        'type': 'Running',
        'icon': Icons.terrain,
        'color': AppColors.running,
      },
      {
        'title': 'Defensa Territorial - Triana',
        'date': 'Domingo 24 Dic',
        'time': '10:00',
        'participants': 18,
        'type': 'Defensa',
        'icon': Icons.shield,
        'color': AppColors.warning,
      },
    ];

    final event = events[index];

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: (event['color'] as Color).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  event['icon'] as IconData,
                  color: event['color'] as Color,
                  size: 20,
                ),
              ),
              
              const SizedBox(width: 12),
              
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event['title'] as String,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      '${event['date']} • ${event['time']}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: (event['color'] as Color).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  event['type'] as String,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: event['color'] as Color,
                  ),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 12),
          
          Row(
            children: [
              Icon(
                Icons.people,
                size: 16,
                color: AppColors.textSecondary,
              ),
              const SizedBox(width: 4),
              Text(
                '${event['participants']} participantes',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              
              const Spacer(),
              
              ElevatedButton(
                onPressed: () {
                  // TODO: Unirse al evento
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: event['color'] as Color,
                  minimumSize: const Size(80, 32),
                ),
                child: const Text('Unirse'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCreateEventButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: () {
          // TODO: Crear nuevo evento
        },
        icon: const Icon(Icons.add),
        label: const Text('Crear Nuevo Evento'),
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.all(16),
        ),
      ),
    );
  }
}

/// Tab de chat
class ChatTab extends StatelessWidget {
  const ChatTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 5,
      itemBuilder: (context, index) {
        return _buildChatItem(context, index);
      },
    );
  }

  Widget _buildChatItem(BuildContext context, int index) {
    final chats = [
      {
        'name': 'Runners Canarios',
        'lastMessage': 'Carlos: ¿Alguien para correr mañana?',
        'time': '14:32',
        'unread': 3,
        'isGroup': true,
        'avatar': 'RC',
      },
      {
        'name': 'Ana Rodríguez',
        'lastMessage': '¡Genial la ruta de ayer! 🏃‍♀️',
        'time': '12:15',
        'unread': 0,
        'isGroup': false,
        'avatar': 'A',
      },
      {
        'name': 'Evento: Trail Bandama',
        'lastMessage': 'Recordatorio: Mañana a las 7:30',
        'time': '10:45',
        'unread': 1,
        'isGroup': true,
        'avatar': 'TB',
      },
      {
        'name': 'Miguel Santos',
        'lastMessage': 'Vamos a conquistar Triana juntos',
        'time': 'Ayer',
        'unread': 0,
        'isGroup': false,
        'avatar': 'M',
      },
      {
        'name': 'Ciclistas GC',
        'lastMessage': 'Nueva ruta disponible en el mapa',
        'time': 'Ayer',
        'unread': 5,
        'isGroup': true,
        'avatar': 'CG',
      },
    ];

    final chat = chats[index];

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Stack(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: chat['isGroup'] as bool 
                  ? AppColors.primaryBlue 
                  : AppColors.textSecondary,
              child: Text(
                chat['avatar'] as String,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.backgroundPrimary,
                ),
              ),
            ),
            if (chat['isGroup'] as bool)
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 16,
                  height: 16,
                  decoration: const BoxDecoration(
                    color: AppColors.primaryYellow,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.group,
                    size: 10,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
          ],
        ),
        
        title: Text(
          chat['name'] as String,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        
        subtitle: Text(
          chat['lastMessage'] as String,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: AppColors.textSecondary,
          ),
        ),
        
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              chat['time'] as String,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
            if ((chat['unread'] as int) > 0) ...[
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: const BoxDecoration(
                  color: AppColors.primaryBlue,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '${chat['unread']}',
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: AppColors.backgroundPrimary,
                  ),
                ),
              ),
            ],
          ],
        ),
        
        onTap: () {
          // TODO: Abrir chat
        },
      ),
    );
  }
}