import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Toybox.WatchUi;

class FaceView extends WatchUi.WatchFace {

    private var _style as FaceStyle;
    private var _complications as ComplicationRow;
    private var _accent as ColorType;

    function initialize() {
        WatchFace.initialize();
        var store = new ComplicationStore();
        _style = new SunArcStyle(store);
        _complications = new ComplicationRow(store);
        _accent = Settings.accentColor();
    }

    function reloadSettings() as Void {
        _accent = Settings.accentColor();
    }

    function onUpdate(dc as Dc) as Void {
        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
        dc.clear();

        var clock = System.getClockTime();
        _style.drawOrnament(dc, clock.hour * 60 + clock.min, _accent);
        _complications.draw(dc, _style.complicationsTop());
    }
}
