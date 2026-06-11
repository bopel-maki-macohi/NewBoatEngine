package newboat.play.song;

import sys.io.File;
import haxe.Json;
import newboat.data.songs.SongMeta;

class Song
{
	public var songID(default, null):String;

	public var meta(default, null):SongMeta;

	public function new(songID:String)
	{
		this.songID = songID.toLowerCase();

		meta = Json.parse(File.getContent('${songID.song()}/meta.json') ?? '{}');
	}
}
