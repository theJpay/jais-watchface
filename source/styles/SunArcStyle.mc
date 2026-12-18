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
    private const SUN_RADIUS = 7;
    private const NIGHT_SUN_RADIUS = 6;
    private const HALO_RADIUS = 14;
    private const HALO_OPACITY = 0.35;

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

        var sunrise = minuteOf(Complications.COMPLICATION_TYPE_SUNRISE);
        var sunset = minuteOf(Complications.COMPLICATION_TYPE_SUNSET);
        var isNight = sunrise != null && sunset != null && (minuteOfDay < sunrise || minuteOfDay > sunset);

        var sunRadians = Math.toRadians(270 - minuteOfDay / 4.0);
        var sunX = cx + RING_RADIUS * Math.cos(sunRadians);
        var sunY = cy - RING_RADIUS * Math.sin(sunRadians);
        if (!isNight) {
            drawHalo(dc, sunX, sunY, accent);
        }
        drawRing(dc, cx, cy);

        if (sunrise != null && sunset != null) {
            drawDayArc(dc, cx, cy, sunrise, sunset);
            drawTicks(dc, cx, cy, sunrise, sunset);
        }

        if (isNight) {
            drawNightSun(dc, sunX, sunY, accent);
        } else {
            drawSun(dc, sunX, sunY, accent);
        }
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

    private function drawHalo(dc as Dc, x as Numeric, y as Numeric, accent as ColorType) as Void {
        dc.setColor(mix(accent, Graphics.COLOR_BLACK, HALO_OPACITY), Graphics.COLOR_TRANSPARENT);
        dc.drawCircle(x, y, HALO_RADIUS);
    }

    private function drawSun(dc as Dc, x as Numeric, y as Numeric, accent as ColorType) as Void {
        dc.setColor(accent, Graphics.COLOR_TRANSPARENT);
        dc.fillCircle(x, y, SUN_RADIUS);
    }

    private function drawNightSun(dc as Dc, x as Numeric, y as Numeric, accent as ColorType) as Void {
        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_TRANSPARENT);
        dc.fillCircle(x, y, NIGHT_SUN_RADIUS);
        dc.setColor(accent, Graphics.COLOR_TRANSPARENT);
        dc.drawCircle(x, y, NIGHT_SUN_RADIUS);
    }

    private function mix(color as ColorType, background as ColorType, amount as Float) as Number {
        var front = color as Number;
        var back = background as Number;
        var mixed = 0;
        for (var shift = 0; shift <= 16; shift += 8) {
            var frontChannel = (front >> shift) & 0xFF;
            var backChannel = (back >> shift) & 0xFF;
            mixed |= Math.round(backChannel + (frontChannel - backChannel) * amount).toNumber() << shift;
        }
        return mixed;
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
