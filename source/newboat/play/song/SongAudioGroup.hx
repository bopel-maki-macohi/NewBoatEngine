package newboat.play.song;

import flixel.sound.FlxSound;
import newboat.audio.AudioGroup;

class SongAudioGroup extends AudioGroup
{
	public function new(song:Song)
	{
		super();

		for (audioName in song?.meta?.audio)
		{
			var sound = new FlxSound().loadEmbedded('${song?.songID?.song()}/audio/$audioName'.audio());
            add(sound);
		}
	}
}
