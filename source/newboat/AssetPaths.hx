package newboat;

class AssetPaths
{
	public static inline function song(song:String)
		return 'assets/songs/${song.toLowerCase()}';

	public static inline function audio(file:String)
		return '$file.ogg';
}
