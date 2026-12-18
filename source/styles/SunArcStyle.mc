import Toybox.Complications;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.System;

class SunArcStyle extends FaceStyle {

    private const RING_RADIUS = 182;
    private const LINE_WIDTH = 3;
    private const RING_COLOR as ColorType = 0x1F1F1F;
    private const DAY_ARC_COLOR as ColorType = 0x4A4A4A;
    private const TICK_COLOR as ColorType = 0x666666;
    private const TICK_HALF_LENGTH = 9;
    private const SUN_RADIUS = 10;
    private const NIGHT_SUN_RADIUS = 9;
    private const HALO_RADIUS = 20;
    private const HALO_OPACITY = 0.35;
    private const TRAIL_OPACITY = 0.5;

    private var _store as ComplicationStore;
    private var _centerX as Number;
    private var _centerY as Number;

    function initialize(store as ComplicationStore) {
        FaceStyle.initialize();
        var settings = System.getDeviceSettings();
        _centerX = settings.screenWidth / 2;
        _centerY = settings.screenHeight / 2;
        _store = store;
        store.subscribe(Complications.COMPLICATION_TYPE_SUNRISE);
        store.subscribe(Complications.COMPLICATION_TYPE_SUNSET);
    }

    function drawOrnament(dc as Dc, minuteOfDay as Number, accent as ColorType) as Void {
        var daylight = daylightTimes();
        var night = isNight(minuteOfDay, daylight);
        var sun = pointAt(angleAt(minuteOfDay), RING_RADIUS);
        dc.setAntiAlias(true);
        dc.setPenWidth(LINE_WIDTH);
        drawHalo(dc, sun, night, accent);
        drawRing(dc);
        drawDayArc(dc, daylight);
        drawTrail(dc, daylight, night, minuteOfDay, accent);
        drawSun(dc, sun, night, accent);
    }

    function complicationsTop() as Number {
        return 175;
    }

    private function drawHalo(dc as Dc, sun as [Numeric, Numeric], night as Boolean, accent as ColorType) as Void {
        if (night) {
            return;
        }
        dc.setColor(Colors.mix(accent, Colors.BACKGROUND, HALO_OPACITY), Graphics.COLOR_TRANSPARENT);
        dc.drawCircle(sun[0], sun[1], HALO_RADIUS);
    }

    private function drawRing(dc as Dc) as Void {
        dc.setColor(RING_COLOR, Graphics.COLOR_TRANSPARENT);
        dc.drawCircle(_centerX, _centerY, RING_RADIUS);
    }

    private function drawDayArc(dc as Dc, daylight as [Float, Float] or Null) as Void {
        if (daylight == null) {
            return;
        }
        var start = arcAngleAt(daylight[0]);
        var end = arcAngleAt(daylight[1]);
        drawArc(dc, start, end);
        drawTick(dc, start);
        drawTick(dc, end);
    }

    private function drawArc(dc as Dc, start as Number, end as Number) as Void {
        dc.setColor(DAY_ARC_COLOR, Graphics.COLOR_TRANSPARENT);
        dc.drawArc(_centerX, _centerY, RING_RADIUS, Graphics.ARC_CLOCKWISE, start, end);
    }

    private function drawTick(dc as Dc, angle as Number) as Void {
        dc.setColor(TICK_COLOR, Graphics.COLOR_TRANSPARENT);
        var inner = pointAt(angle, RING_RADIUS - TICK_HALF_LENGTH);
        var outer = pointAt(angle, RING_RADIUS + TICK_HALF_LENGTH);
        dc.drawLine(inner[0], inner[1], outer[0], outer[1]);
    }

    private function drawTrail(dc as Dc, daylight as [Float, Float] or Null, night as Boolean, minuteOfDay as Number, accent as ColorType) as Void {
        if (daylight == null || night) {
            return;
        }
        var start = arcAngleAt(daylight[0]);
        var end = arcAngleAt(minuteOfDay);
        if (start == end) {
            return;
        }
        dc.setColor(Colors.mix(accent, DAY_ARC_COLOR, TRAIL_OPACITY), Graphics.COLOR_TRANSPARENT);
        dc.drawArc(_centerX, _centerY, RING_RADIUS, Graphics.ARC_CLOCKWISE, start, end);
    }

    private function drawSun(dc as Dc, sun as [Numeric, Numeric], night as Boolean, accent as ColorType) as Void {
        if (night) {
            dc.setColor(Colors.BACKGROUND, Graphics.COLOR_TRANSPARENT);
            dc.fillCircle(sun[0], sun[1], NIGHT_SUN_RADIUS);
            dc.setColor(accent, Graphics.COLOR_TRANSPARENT);
            dc.drawCircle(sun[0], sun[1], NIGHT_SUN_RADIUS);
        } else {
            dc.setColor(accent, Graphics.COLOR_TRANSPARENT);
            dc.fillCircle(sun[0], sun[1], SUN_RADIUS);
        }
    }

    private function isNight(minuteOfDay as Number, daylight as [Float, Float] or Null) as Boolean {
        return daylight != null && (minuteOfDay < daylight[0] || minuteOfDay > daylight[1]);
    }

    private function daylightTimes() as [Float, Float] or Null {
        var sunrise = minuteOf(Complications.COMPLICATION_TYPE_SUNRISE);
        var sunset = minuteOf(Complications.COMPLICATION_TYPE_SUNSET);
        if (sunrise == null || sunset == null) {
            return null;
        }
        return [sunrise, sunset];
    }

    private function minuteOf(type as Complications.Type) as Float? {
        var seconds = _store.value(type);
        if (seconds == null || seconds instanceof String) {
            return null;
        }
        return seconds.toFloat() / 60;
    }

    private function angleAt(minute as Numeric) as Float {
        return 270 - minute.toFloat() / 4;
    }

    private function arcAngleAt(minute as Numeric) as Number {
        var angle = Math.round(angleAt(minute)).toNumber();
        return angle < 0 ? angle + 360 : angle;
    }

    private function pointAt(angle as Numeric, radius as Number) as [Numeric, Numeric] {
        var radians = Math.toRadians(angle);
        return [_centerX + radius * Math.cos(radians), _centerY - radius * Math.sin(radians)];
    }
}
