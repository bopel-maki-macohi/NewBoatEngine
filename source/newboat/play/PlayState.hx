package newboat.play;

import flixel.addons.sound.FlxRhythmConductorUtil;
import newboat.play.song.SongAudioGroup;
import newboat.play.song.Song;

class PlayState extends ConductorState
{
    public var song:Song;

    public var songAudio:SongAudioGroup;

	override function create()
	{
		super.create();

        song = new Song('bopeebo');
        conductor.setupTimeChanges(FlxRhythmConductorUtil.parseTimeChanges(song?.meta?.bpmChanges));

        songAudio = new SongAudioGroup(song);
	}
}
