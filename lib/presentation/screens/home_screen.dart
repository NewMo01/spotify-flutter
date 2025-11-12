import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify/general/general.dart';
import 'package:spotify/logic/cubit/auth_cubit.dart';
import 'package:spotify/logic/cubit/mode_cubit.dart';
import 'package:spotify/logic/cubit/songs_cubit.dart';
import 'package:spotify/presentation/widgets/appbar.dart';
import 'package:spotify/presentation/widgets/home_playlist.dart';
import 'package:spotify/presentation/widgets/home_tab_pages.dart';
import 'package:spotify/presentation/widgets/small_widgets.dart';
import 'package:spotify/presentation/widgets/text.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late final TabController _tabController;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    _tabController = TabController(length: 4, vsync: this);
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(_scrollController.offset);
      }
    });
  }

  @override
  dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: MyAppBar(
          hidebackBtn: true,
          title: buildLogoImg(),
          actions: [
            IconButton(
              onPressed: () {
                context.read<ModeCubit>().toggleMode();
              },
              icon: const Icon(Icons.mode_night_outlined),
            ),

            IconButton(
              onPressed: () {
                Navigator.of(context).pushNamed(
                  AppRoutes.profile,
                  arguments:
                      (context.read<AuthCubit>().state
                              as AuthCubitUserSignedState)
                          .user,
                );
              },
              icon: const Icon(Icons.person),
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(left: screenWidth * 0.068, bottom: 20),
            child: Column(
              children: [
                _buildCard(),
                SizedBox(height: screenHeight * 0.044),
                _buildTabBar(),
                SizedBox(height: screenHeight * 0.031),
                _buildTabs(),
                const SizedBox(height: 37),
                _buildPlaylistRow(),
                const SizedBox(height: 26),
                BlocBuilder<SongsCubit, SongsState>(
                  builder: (context, state) {
                    switch (state) {
                      case SongsCubitLoadingState():
                        return const Center(child: CircularProgressIndicator());
                      case SongsCubitFailureState():
                        return Center(child: Text('Error: ${state.error.msg}'));
                      case SongsCubitLoadedState():
                        return MyPlaylist(
                          scrollController: _scrollController,
                          songs: state.songs,
                        );
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  _buildPlaylistRow() => Padding(
    padding: EdgeInsets.only(right: screenWidth * 0.068),
    child: const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        MyText(txt: 'Playlist', size: 20, weight: FontWeight.bold),
        MyText(txt: 'see more', size: 12, weight: FontWeight.w400),
      ],
    ),
  );

  _buildTabs() => SizedBox(
    width: double.infinity,
    height: screenHeight * 0.22,
    child: TabBarView(
      controller: _tabController,
      children: [
        BlocBuilder<SongsCubit, SongsState>(
          builder: (context, state) {
            switch (state) {
              case SongsCubitLoadingState():
                return const Center(child: CircularProgressIndicator());
              case SongsCubitFailureState():
                return Center(child: Text('Error: ${state.error.msg}'));
              case SongsCubitLoadedState():
                log.d(state.songs.length);
                return NewsPage(
                  itemCount: state.songs.length,
                  songs: state.songs,
                );
            }
          },
        ),
        const Center(child: Text('Videos Content')),
        const Center(child: Text('Artists Content')),
        const Center(child: Text('Podcasts Content')),
      ],
    ),
  );

  _buildTabBar() => SizedBox(
    width: double.infinity,
    height: 30,
    child: TabBar(
      controller: _tabController,
      indicatorColor: AppColors.green,
      dividerHeight: 0,
      indicatorPadding: EdgeInsets.symmetric(horizontal: 12),
      labelColor: Theme.of(context).brightness == Brightness.dark
          ? AppColors.textWhite
          : Colors.black,
      labelStyle: TextStyle(
        fontFamily: AppFontFamily.figtree,
        fontSize: 20,
        fontWeight: FontWeight.w500,
      ),
      unselectedLabelColor: Theme.of(context).brightness == Brightness.dark
          ? AppColors.textThinGrey.withValues(alpha: 0.5)
          : AppColors.textThinGrey,
      unselectedLabelStyle: TextStyle(
        fontFamily: AppFontFamily.figtree,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
      tabs: const [
        Tab(text: 'News'),
        Tab(text: 'Videos'),
        Tab(text: 'Artists'),
        Tab(text: 'Podcasts'),
      ],
      isScrollable: true,
    ),
  );

  _buildCard() => SizedBox(
    height: screenHeight * 0.2,
    child: Padding(
      padding: EdgeInsets.only(right: screenWidth * 0.068),
      child: Stack(
        children: [
          Align(
            alignment: Alignment.bottomCenter,
            child: Image.asset(AppImages.homeCard),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 20),
              child: Image.asset(AppImages.homeCardImg),
            ),
          ),
        ],
      ),
    ),
  );
}
