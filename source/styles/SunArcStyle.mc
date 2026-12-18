import Toybox.Complications;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;

class SunArcStyle extends FaceStyle {

    private const RING_RADIUS = 192;
    private const LINE_WIDTH = 2;
    private const RING_COLOR as ColorType = 0x1F1F1F;
    private const DAY_ARC_COLOR as ColorType = 0x4A4A4A;
    private const TICK_COLOR as ColorType = 0x666666;
    private const TICK_HALF_LENGTH = 9;

    private var _store as ComplicationStore;

    function initialize(store as ComplicationStore) {
        FaceStyle.initialize();
        _store = store;
        store.subscribe(Complications.COMPLICATION_TYPE_SUNRISE);
        store.subscribe(Complications.COMPLICATION_TYPE_SUNSET);
    }

    function drawOrnament(dc as Dc, minuteOfDay as Number, accent as ColorType) as Void {
        var cx = dc.getWidth() / 2;
        var cy = dc.getHeight() / 2;
        dc.setAntiAlias(true);
        dc.setPenWidth(LINE_WIDTH);
        drawRing(dc, cx, cy);

        var sunrise = minuteOf(Complications.COMPLICATION_TYPE_SUNRISE);
        var sunset = minuteOf(Complications.COMPLICATION_TYPE_SUNSET);
        if (sunrise != null && sunset != null) {
            drawDayArc(dc, cx, cy, sunrise, sunset);
            drawTicks(dc, cx, cy, sunrise, sunset);
        }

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

    private function drawDayArc(dc as Dc, cx as Number, cy as Number, sunrise as Float, sunset as Float) as Void {
        dc.setColor(DAY_ARC_COLOR, Graphics.COLOR_TRANSPARENT);
        dc.drawArc(cx, cy, RING_RADIUS, Graphics.ARC_CLOCKWISE, degreesAt(sunrise), degreesAt(sunset));
    }

    private function drawTicks(dc as Dc, cx as Number, cy as Number, sunrise as Float, sunset as Float) as Void {
        dc.setColor(TICK_COLOR, Graphics.COLOR_TRANSPARENT);
        drawTick(dc, cx, cy, sunrise);
        drawTick(dc, cx, cy, sunset);
    }

    private function drawTick(dc as Dc, cx as Number, cy as Number, minute as Float) as Void {
        var radians = Math.toRadians(degreesAt(minute));
        var cos = Math.cos(radians);
        var sin = Math.sin(radians);
        var inner = RING_RADIUS - TICK_HALF_LENGTH;
        var outer = RING_RADIUS + TICK_HALF_LENGTH;
        dc.drawLine(cx + inner * cos, cy - inner * sin, cx + outer * cos, cy - outer * sin);
    }

    private function minuteOf(type as Complications.Type) as Float? {
        var seconds = _store.value(type);
        if (seconds == null || seconds instanceof String) {
            return null;
        }
        return seconds.toFloat() / 60;
    }

    private function degreesAt(minute as Float) as Number {
        var degrees = Math.round(270 - minute / 4).toNumber();
        return degrees < 0 ? degrees + 360 : degrees;
    }
}
