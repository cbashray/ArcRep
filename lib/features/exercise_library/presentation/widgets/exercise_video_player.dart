import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:video_player/video_player.dart';

import '../../../../core/theme/app_theme.dart';

/// Volt Beast styled video player for exercise demonstrations.
///
/// Does not autoplay by default, disposes its controller on unmount, and
/// gracefully handles missing assets or initialization errors.
class ExerciseVideoPlayer extends StatefulWidget {
  final String? assetPath;
  final String exerciseName;

  const ExerciseVideoPlayer({
    super.key,
    required this.assetPath,
    required this.exerciseName,
  });

  @override
  State<ExerciseVideoPlayer> createState() => _ExerciseVideoPlayerState();
}

class _ExerciseVideoPlayerState extends State<ExerciseVideoPlayer> {
  VideoPlayerController? _controller;
  bool _isInitializing = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _initController();
  }

  @override
  void didUpdateWidget(covariant ExerciseVideoPlayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.assetPath != widget.assetPath) {
      _disposeController();
      _initController();
    }
  }

  Future<void> _initController() async {
    final path = widget.assetPath;
    if (path == null || path.isEmpty) return;

    setState(() {
      _isInitializing = true;
      _errorMessage = null;
    });

    final controller = VideoPlayerController.asset(path);
    _controller = controller;
    controller.addListener(_onControllerUpdate);

    try {
      await controller.initialize();
      if (!mounted) return;
      setState(() => _isInitializing = false);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isInitializing = false;
        _errorMessage = 'Unable to load demonstration video.';
      });
    }
  }

  void _onControllerUpdate() {
    if (mounted) setState(() {});
  }

  void _disposeController() {
    _controller?.removeListener(_onControllerUpdate);
    _controller?.dispose();
    _controller = null;
  }

  @override
  void dispose() {
    _disposeController();
    super.dispose();
  }

  String _formatDuration(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  Future<void> _togglePlay() async {
    final c = _controller;
    if (c == null || !c.value.isInitialized) return;
    if (c.value.isPlaying) {
      await c.pause();
    } else {
      if (c.value.position >= c.value.duration && c.value.duration > Duration.zero) {
        await c.seekTo(Duration.zero);
      }
      await c.play();
    }
  }

  Future<void> _replay() async {
    final c = _controller;
    if (c == null || !c.value.isInitialized) return;
    await c.seekTo(Duration.zero);
    await c.play();
  }

  Future<void> _openFullscreen() async {
    final c = _controller;
    if (c == null || !c.value.isInitialized) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        fullscreenDialog: true,
        builder: (_) => _FullscreenVideoPage(
          controller: c,
          title: widget.exerciseName,
          formatDuration: _formatDuration,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    if (widget.assetPath == null || widget.assetPath!.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(AppTheme.radiusLg),
          border: Border.all(color: theme.colorScheme.outlineVariant),
        ),
        child: Column(
          children: [
            Icon(
              Icons.videocam_off_outlined,
              size: 36,
              color: theme.colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 10),
            Text(
              'No Demonstration Video Yet',
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Follow the form cues and target muscles below.',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 12,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      );
    }

    if (_errorMessage != null) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(AppTheme.radiusLg),
          border: Border.all(color: AppTheme.pulse.withValues(alpha: 0.4)),
        ),
        child: Column(
          children: [
            const Icon(Icons.error_outline_rounded, color: AppTheme.pulse, size: 36),
            const SizedBox(height: 8),
            Text(
              _errorMessage!,
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () {
                _disposeController();
                _initController();
              },
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    final c = _controller;
    final initialized = c != null && c.value.isInitialized;
    final aspectRatio = initialized && c.value.aspectRatio > 0 ? c.value.aspectRatio : 16 / 9;
    final isPlaying = initialized && c.value.isPlaying;
    final isEnded = initialized &&
        c.value.duration > Duration.zero &&
        c.value.position >= c.value.duration;

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.darkBackground,
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        border: Border.all(
          color: isDark
              ? AppTheme.volt.withValues(alpha: 0.28)
              : theme.colorScheme.outlineVariant,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AspectRatio(
            aspectRatio: aspectRatio,
            child: Stack(
              alignment: Alignment.center,
              children: [
                if (initialized)
                  GestureDetector(
                    onTap: _togglePlay,
                    child: VideoPlayer(c),
                  )
                else
                  Container(
                    color: AppTheme.darkSurface,
                    child: Center(
                      child: _isInitializing
                          ? const CircularProgressIndicator(color: AppTheme.volt)
                          : const SizedBox.shrink(),
                    ),
                  ),
                if (initialized && !isPlaying)
                  GestureDetector(
                    onTap: isEnded ? _replay : _togglePlay,
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        gradient: AppTheme.voltGradient,
                        shape: BoxShape.circle,
                        boxShadow: AppTheme.glow(AppTheme.volt, strength: 0.45, blur: 20),
                      ),
                      child: Icon(
                        isEnded ? Icons.replay_rounded : Icons.play_arrow_rounded,
                        size: 34,
                        color: AppTheme.darkBackground,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          // Controls bar
          Container(
            color: AppTheme.darkSurface,
            padding: const EdgeInsets.fromLTRB(12, 8, 8, 10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (initialized)
                  VideoProgressIndicator(
                    c,
                    allowScrubbing: true,
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    colors: const VideoProgressColors(
                      playedColor: AppTheme.volt,
                      bufferedColor: Color(0xFF3A3E47),
                      backgroundColor: Color(0xFF23252B),
                    ),
                  ),
                Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        isEnded
                            ? Icons.replay_rounded
                            : (isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded),
                        color: AppTheme.volt,
                      ),
                      tooltip: isEnded ? 'Replay' : (isPlaying ? 'Pause' : 'Play'),
                      onPressed: initialized ? (isEnded ? _replay : _togglePlay) : null,
                    ),
                    IconButton(
                      icon: const Icon(Icons.replay_rounded, color: Colors.white70, size: 20),
                      tooltip: 'Replay from start',
                      onPressed: initialized ? _replay : null,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      initialized
                          ? '${_formatDuration(c.value.position)} / ${_formatDuration(c.value.duration)}'
                          : '00:00 / 00:00',
                      style: GoogleFonts.oswald(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.white70,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.fullscreen_rounded, color: Colors.white),
                      tooltip: 'Fullscreen',
                      onPressed: initialized ? _openFullscreen : null,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FullscreenVideoPage extends StatefulWidget {
  final VideoPlayerController controller;
  final String title;
  final String Function(Duration) formatDuration;

  const _FullscreenVideoPage({
    required this.controller,
    required this.title,
    required this.formatDuration,
  });

  @override
  State<_FullscreenVideoPage> createState() => _FullscreenVideoPageState();
}

class _FullscreenVideoPageState extends State<_FullscreenVideoPage> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    widget.controller.addListener(_update);
  }

  void _update() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    widget.controller.removeListener(_update);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final isPlaying = c.value.isPlaying;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text(widget.title),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: AspectRatio(
                  aspectRatio: c.value.aspectRatio > 0 ? c.value.aspectRatio : 16 / 9,
                  child: GestureDetector(
                    onTap: () => isPlaying ? c.pause() : c.play(),
                    child: VideoPlayer(c),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  VideoProgressIndicator(
                    c,
                    allowScrubbing: true,
                    colors: const VideoProgressColors(
                      playedColor: AppTheme.volt,
                      bufferedColor: Color(0xFF3A3E47),
                      backgroundColor: Color(0xFF23252B),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      IconButton(
                        icon: Icon(
                          isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                          color: AppTheme.volt,
                          size: 30,
                        ),
                        onPressed: () => isPlaying ? c.pause() : c.play(),
                      ),
                      Text(
                        '${widget.formatDuration(c.value.position)} / ${widget.formatDuration(c.value.duration)}',
                        style: GoogleFonts.oswald(color: Colors.white, fontSize: 14),
                      ),
                      const Spacer(),
                      IconButton(
                        icon: const Icon(Icons.fullscreen_exit_rounded, color: Colors.white),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
