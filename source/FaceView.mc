import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Toybox.WatchUi;

class FaceView extends WatchUi.WatchFace {

    // Active Green, until the Accent setting exists.
    private const ACCENT as ColorType = 0x52B6AD;

    private var _style as FaceStyle;
    private var _complications as ComplicationRow;

    function initialize() {
        WatchFace.initialize();
        _style = new SunArcStyle();
        _complications = new ComplicationRow();
    }

    function onUpdate(dc as Dc) as Void {
        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
        dc.clear();

        var clock = System.getClockTime();
        _style.drawOrnament(dc, clock.hour * 60 + clock.min, ACCENT);
        _complications.draw(dc, _style.complicationsTop());
    }
}
