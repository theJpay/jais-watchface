import Toybox.Complications;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Toybox.WatchUi;

class ComplicationRow {

    private const SLOT_WIDTH = 92;
    private const SLOT_GAP = 22;
    private const ICON_GAP = 8;
    private const ICON_COLOR as ColorType = 0x8C8C8C;
    private const UNIT_COLOR as ColorType = 0x8C8C8C;
    private const NUMBER_FONT = Graphics.FONT_XTINY;
    private const MISSING_VALUE = "--";

    private var _store as ComplicationStore;
    private var _types as Array<Complications.Type> = [
        Complications.COMPLICATION_TYPE_BODY_BATTERY,
        Complications.COMPLICATION_TYPE_BATTERY,
        Complications.COMPLICATION_TYPE_STEPS
    ];
    private var _units as Array<String> = ["", "%", ""];
    private var _icons as Array<BitmapResource>;
    private var _chargingIcon as BitmapResource;

    function initialize(store as ComplicationStore) {
        _store = store;
        for (var i = 0; i < _types.size(); i++) {
            store.subscribe(_types[i]);
        }
        _icons = [
            WatchUi.loadResource(Rez.Drawables.BodyBatteryIcon) as BitmapResource,
            WatchUi.loadResource(Rez.Drawables.BatteryIcon) as BitmapResource,
            WatchUi.loadResource(Rez.Drawables.StepsIcon) as BitmapResource
        ];
        _chargingIcon = WatchUi.loadResource(Rez.Drawables.BatteryChargingIcon) as BitmapResource;
    }

    function draw(dc as Dc, top as Number) as Void {
        var count = _types.size();
        var rowWidth = count * SLOT_WIDTH + (count - 1) * SLOT_GAP;
        var left = (dc.getWidth() - rowWidth) / 2;

        for (var i = 0; i < count; i++) {
            var centerX = left + i * (SLOT_WIDTH + SLOT_GAP) + SLOT_WIDTH / 2;
            var icon = iconAt(i);
            dc.drawBitmap2(centerX - icon.getWidth() / 2, top, icon, {:tintColor => ICON_COLOR});
            var value = _store.value(_types[i]);
            var numberTop = top + icon.getHeight() + ICON_GAP;
            if (value == null) {
                drawNumber(dc, centerX, numberTop, MISSING_VALUE, "");
            } else {
                drawNumber(dc, centerX, numberTop, format(value), _units[i]);
            }
        }
    }

    private function iconAt(index as Number) as BitmapResource {
        if (_types[index] == Complications.COMPLICATION_TYPE_BATTERY && System.getSystemStats().charging) {
            return _chargingIcon;
        }
        return _icons[index];
    }

    private function format(value as Complications.Value) as String {
        if (value instanceof Float || value instanceof Double) {
            return value.toNumber().toString();
        }
        return value.toString();
    }

    private function drawNumber(dc as Dc, centerX as Number, top as Number, value as String, unit as String) as Void {
        var valueWidth = dc.getTextWidthInPixels(value, NUMBER_FONT);
        var x = centerX - (valueWidth + dc.getTextWidthInPixels(unit, NUMBER_FONT)) / 2;

        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(x, top, NUMBER_FONT, value, Graphics.TEXT_JUSTIFY_LEFT);
        dc.setColor(UNIT_COLOR, Graphics.COLOR_TRANSPARENT);
        dc.drawText(x + valueWidth, top, NUMBER_FONT, unit, Graphics.TEXT_JUSTIFY_LEFT);
    }
}
