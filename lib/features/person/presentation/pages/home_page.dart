import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:people_randomizer/core/di/core_di.dart';
import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';
import 'package:people_randomizer/features/person/presentation/cubits/home_cubit.dart';
import 'package:people_randomizer/features/person/presentation/cubits/home_state.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const routerName = 'home';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_) => sl<HomeCubit>(), child: _HomeView());
  }
}

class _HomeView extends StatefulWidget {
  const _HomeView();

  @override
  State<_HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<_HomeView>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    context.read<HomeCubit>().startTicker(this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('People Randomizer')),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          final isLoading = state is HomeLoading || state is HomeInitial;

          final displayList = switch (state) {
            HomeSuccess(people: final people) => people,
            _ => List.generate(7, (index) => PersonEntity.fake()),
          };
          return Skeletonizer(
            enabled: isLoading,
            child: ListView.separated(
              itemCount: displayList.length,
              separatorBuilder: (context, index) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final person = displayList[index];
                return ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.person)),
                  title: Text(person.name.fullName),
                  subtitle: Text(person.email),
                  onTap: () {
                    print(person.toString());
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
