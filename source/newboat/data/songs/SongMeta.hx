package newboat.data.songs;

import flixel.addons.sound.MusicTimeChangeEvent.MusicTimeChangeData;

typedef SongMeta =
{
	var audio:Array<String>;
	var bpmChanges:Array<MusicTimeChangeData>;
}
