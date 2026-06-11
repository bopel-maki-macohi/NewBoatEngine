package newboat;

import flixel.addons.sound.FlxRhythmConductor;
import flixel.FlxState;

class ConductorState extends FlxState
{
	public var conductor(get, never):FlxRhythmConductor;

	function get_conductor():FlxRhythmConductor
		return FlxRhythmConductor.instance;

	public function refreshConductor()
	{
		FlxRhythmConductor.reset();

		conductor.onBeatHit.add(onBeatHit);
		conductor.onBpmChange.add(onBpmChange);
		conductor.onMeasureHit.add(onMeasureHit);
		conductor.onStepHit.add(onStepHit);
	}

	public function onBeatHit(beat:Int, backward:Bool) {}

	public function onBpmChange(bpm:Float, backward:Bool) {}

	public function onMeasureHit(measure:Int, backward:Bool) {}

	public function onStepHit(step:Int, backward:Bool) {}
}
