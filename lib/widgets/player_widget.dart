import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:u_life/main.dart';
import 'package:u_life/models/search_products.dart';

enum PlayerState { stopped, playing, paused }
enum PlayingRouteState { speakers, earpiece }

class PlayerWidget extends StatefulWidget {
  List<String> url;
  final PlayerMode mode;

  PlayerWidget({Key key, this.url, this.mode = PlayerMode.MEDIA_PLAYER})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _PlayerWidgetState(url, mode);
  }
}

class _PlayerWidgetState extends State<PlayerWidget> {
  List<String> url;
  PlayerMode mode;
  Widget _button;
  Widget _playButton;
  Widget _stopButton;

  AudioPlayer _audioPlayer;
  AudioPlayerState _audioPlayerState;
  Duration _duration;
  Duration _position;

  PlayerState _playerState = PlayerState.stopped;
  PlayingRouteState _playingRouteState = PlayingRouteState.speakers;
  StreamSubscription _durationSubscription;
  StreamSubscription _positionSubscription;
  StreamSubscription _playerCompleteSubscription;
  StreamSubscription _playerErrorSubscription;
  StreamSubscription _playerStateSubscription;
  StreamSubscription<PlayerControlCommand> _playerControlCommandSubscription;

  get _isPlaying => _playerState == PlayerState.playing;
  get _isPaused => _playerState == PlayerState.paused;
  get _durationText => _duration?.toString()?.split('.')?.first ?? '';
  get _positionText => _position?.toString()?.split('.')?.first ?? '';

  get _isPlayingThroughEarpiece =>
      _playingRouteState == PlayingRouteState.earpiece;

  _PlayerWidgetState(this.url, PlayerMode mode) {
    this.mode = mode;

    this._stopButton = Container(
      height: 20,
      child: IconButton(
        key: Key('pause_button'),
        onPressed: () {
          _pause();
        },
        iconSize: 20.0,
        icon: Icon(Icons.pause),
        color: MyApp.Color_text60,
        padding: const EdgeInsets.all(0),
      ),
    );

    this._playButton = Container(
      height: 20,
      child: IconButton(
        key: Key('play_button'),
        onPressed: () {
          _play();
        },
        iconSize: 20.0,
        icon: Icon(Icons.play_arrow),
        color: MyApp.Color_text60,
        padding: const EdgeInsets.all(0),
      ),
    );
    this._button = _playButton;
  }

  @override
  void initState() {
    super.initState();
    _initAudioPlayer();
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    _durationSubscription?.cancel();
    _positionSubscription?.cancel();
    _playerCompleteSubscription?.cancel();
    _playerErrorSubscription?.cancel();
    _playerStateSubscription?.cancel();
    _playerControlCommandSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            this._button,
            /*
            IconButton(
              key: Key('play_button'),
              onPressed: _isPlaying ? null : () => _play(),
              iconSize: 32.0,
              icon: Icon(Icons.play_arrow),
              color: MyApp.Color_text60,
            ),*/
            //this._stopButton,
            // IconButton(
            //   //key: Key('pause_button'),
            //   onPressed: _isPlaying ? () => _pause() : null,
            //   iconSize: 32.0,
            //   icon: Icon(Icons.pause),
            //   color: MyApp.Color_text60,
            // ),
            /*IconButton(
              key: Key('stop_button'),
              onPressed: _isPlaying || _isPaused ? () => _stop() : null,
              iconSize: 32.0,
              icon: Icon(Icons.stop),
              color: MyApp.Color_text60,
            ),*/
            Container(
              height: 20,
              child: IconButton(
                padding: const EdgeInsets.all(0),
                onPressed: _earpieceOrSpeakersToggle,
                iconSize: 20.0,
                icon: _isPlayingThroughEarpiece
                    ? Icon(Icons.volume_up)
                    : Icon(Icons.hearing),
                color: MyApp.Color_text60,
              ),
            ),
            Container(
              height: 10,
              width: 168,
              child: Slider(
                inactiveColor: MyApp.Color_text60,
                activeColor: MyApp.Color_text,
                onChanged: (v) {
                  final Position = v * _duration.inMilliseconds;
                  _audioPlayer.seek(Duration(milliseconds: Position.round()));
                },
                value: (_position != null &&
                        _duration != null &&
                        _position.inMilliseconds > 0 &&
                        _position.inMilliseconds < _duration.inMilliseconds)
                    ? _position.inMilliseconds / _duration.inMilliseconds
                    : 0.0,
              ),
            )
          ],
        ),
        // Column(
        //   mainAxisSize: MainAxisSize.min,
        //   children: [
        //     Padding(
        //       padding: EdgeInsets.all(0),
        //       child: Stack(
        //         children: [
        //           Slider(
        //             inactiveColor: MyApp.Color_text60,
        //             activeColor: MyApp.Color_text,
        //             onChanged: (v) {
        //               final Position = v * _duration.inMilliseconds;
        //               _audioPlayer
        //                   .seek(Duration(milliseconds: Position.round()));
        //             },
        //             value: (_position != null &&
        //                     _duration != null &&
        //                     _position.inMilliseconds > 0 &&
        //                     _position.inMilliseconds < _duration.inMilliseconds)
        //                 ? _position.inMilliseconds / _duration.inMilliseconds
        //                 : 0.0,
        //           ),
        //         ],
        //       ),
        //     ),
        //     Text(
        //       _position != null
        //           ? '${_positionText ?? ''} / ${_durationText ?? ''}'
        //           : _duration != null
        //               ? _durationText
        //               : '',
        //       style: TextStyle(fontSize: 12.0, color: MyApp.Color_text_button),
        //     ),
        //   ],
        // ),
        //Text('State: $_audioPlayerState')
      ],
    );
  }

  void _initAudioPlayer() {
    _audioPlayer = AudioPlayer(mode: mode);

    _durationSubscription = _audioPlayer.onDurationChanged.listen((duration) {
      setState(() => _duration = duration);

      // TODO implemented for iOS, waiting for android impl
      if (Theme.of(context).platform == TargetPlatform.iOS) {
        // (Optional) listen for notification updates in the background
        _audioPlayer.startHeadlessService();

        // set at least title to see the notification bar on ios.
        _audioPlayer.setNotification(
          title: 'App Name',
          artist: 'Artist or blank',
          albumTitle: 'Name or blank',
          imageUrl: 'url or blank',
          // forwardSkipInterval: const Duration(seconds: 30), // default is 30s
          // backwardSkipInterval: const Duration(seconds: 30), // default is 30s
          duration: duration,
          elapsedTime: Duration(seconds: 0),
          hasNextTrack: true,
          hasPreviousTrack: false,
        );
      }
    });

    _positionSubscription =
        _audioPlayer.onAudioPositionChanged.listen((p) => setState(() {
              _position = p;
            }));

    _playerCompleteSubscription =
        _audioPlayer.onPlayerCompletion.listen((event) {
      _onComplete();
      setState(() {
        _position = _duration;
      });
    });

    _playerErrorSubscription = _audioPlayer.onPlayerError.listen((msg) {
      print('audioPlayer error : $msg');
      setState(() {
        _playerState = PlayerState.stopped;
        _duration = Duration(seconds: 0);
        _position = Duration(seconds: 0);
      });
    });

    _playerControlCommandSubscription =
        _audioPlayer.onPlayerCommand.listen((command) {
      print('command');
    });

    _audioPlayer.onPlayerStateChanged.listen((state) {
      if (!mounted) return;
      setState(() {
        _audioPlayerState = state;
      });
    });

    _audioPlayer.onNotificationPlayerStateChanged.listen((state) {
      if (!mounted) return;
      setState(() => _audioPlayerState = state);
    });

    _playingRouteState = PlayingRouteState.speakers;
  }

  Future<int> _play() async {
    print("tut: " + this.url.first);
    this._button = this._stopButton;
    final playPosition = (_position != null &&
            _duration != null &&
            _position.inMilliseconds > 0 &&
            _position.inMilliseconds < _duration.inMilliseconds)
        ? _position
        : null;
    final result = await _audioPlayer.play(url.first, position: playPosition);
    if (result == 1) setState(() => _playerState = PlayerState.playing);
    //this._button = this._playButton;
    // default playback rate is 1.0
    // this should be called after _audioPlayer.play() or _audioPlayer.resume()
    // this can also be called everytime the user wants to change playback rate in the UI
    _audioPlayer.setPlaybackRate(playbackRate: 1.0);

    return result;
  }

  Future<int> _pause() async {
    final result = await _audioPlayer.pause();
    if (result == 1) setState(() => _playerState = PlayerState.paused);
    this._button = this._playButton;
    return result;
  }

  Future<int> _earpieceOrSpeakersToggle() async {
    final result = await _audioPlayer.earpieceOrSpeakersToggle();
    if (result == 1)
      setState(() => _playingRouteState =
          _playingRouteState == PlayingRouteState.speakers
              ? PlayingRouteState.earpiece
              : PlayingRouteState.speakers);
    return result;
  }

  Future<int> _stop() async {
    final result = await _audioPlayer.stop();
    if (result == 1) {
      setState(() {
        _playerState = PlayerState.stopped;
        _position = Duration();
      });
    }
    return result;
  }

  void _onComplete() {
    this._button = this._playButton;
    setState(() => _playerState = PlayerState.stopped);
  }
}
