import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;

class SunArcStyle extends FaceStyle {

    function initialize() {
        FaceStyle.initialize();
    }

    function drawOrnament(dc as Dc, minuteOfDay as Number, accent as ColorType) as Void {
        // Placeholder: a dot that goes round once a day, midnight at the bottom.
        var angle = minuteOfDay / 1440.0 * 2 * Math.PI + Math.PI;
        var cx = dc.getWidth() / 2;
        var cy = dc.getHeight() / 2;
        var r = cx * 0.85;
        dc.setColor(accent, Graphics.COLOR_TRANSPARENT);
        dc.fillCircle(cx + r * Math.sin(angle), cy - r * Math.cos(angle), 7);
    }

    function complicationsTop() as Number {
        return 178;
    }
}
