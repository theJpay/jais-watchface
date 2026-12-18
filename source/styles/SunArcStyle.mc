import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;

class SunArcStyle extends FaceStyle {

    private const RING_RADIUS = 192;
    private const LINE_WIDTH = 2;
    private const RING_COLOR as ColorType = 0x1F1F1F;

    function initialize() {
        FaceStyle.initialize();
    }

    function drawOrnament(dc as Dc, minuteOfDay as Number, accent as ColorType) as Void {
        var cx = dc.getWidth() / 2;
        var cy = dc.getHeight() / 2;
        dc.setAntiAlias(true);
        dc.setPenWidth(LINE_WIDTH);
        drawRing(dc, cx, cy);

        // Placeholder: a dot that goes round once a day, midnight at the bottom.
        var angle = minuteOfDay / 1440.0 * 2 * Math.PI + Math.PI;
        var r = cx * 0.85;
        dc.setColor(accent, Graphics.COLOR_TRANSPARENT);
        dc.fillCircle(cx + r * Math.sin(angle), cy - r * Math.cos(angle), 7);
    }

    function complicationsTop() as Number {
        return 178;
    }

    private function drawRing(dc as Dc, cx as Number, cy as Number) as Void {
        dc.setColor(RING_COLOR, Graphics.COLOR_TRANSPARENT);
        dc.drawCircle(cx, cy, RING_RADIUS);
    }
}
