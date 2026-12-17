import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.System;
import Toybox.WatchUi;

class FaceView extends WatchUi.WatchFace {

    function initialize() {
        WatchFace.initialize();
    }

    function onUpdate(dc as Dc) as Void {
        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
        dc.clear();

        // Placeholder: a dot that goes round once a day, midnight at the bottom.
        var clock = System.getClockTime();
        var minutes = clock.hour * 60 + clock.min;
        var angle = minutes / 1440.0 * 2 * Math.PI + Math.PI;
        var cx = dc.getWidth() / 2;
        var cy = dc.getHeight() / 2;
        var r = cx * 0.85;
        dc.setColor(0x52B6AD, Graphics.COLOR_TRANSPARENT);
        dc.fillCircle(cx + r * Math.sin(angle), cy - r * Math.cos(angle), 7);
    }
}
