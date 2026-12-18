import Toybox.Complications;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;

class ComplicationRow {

    private const SLOT_PITCH = 100;
    private const ICON_GAP = 8;
    private const NUMBER_FONT = Graphics.FONT_XTINY;
    private const MISSING_VALUE = "--";

    private var _store as ComplicationStore;
    private var _slots as Array<Complications.Type> = [
        Complications.COMPLICATION_TYPE_BODY_BATTERY,
        Complications.COMPLICATION_TYPE_BATTERY,
        Complications.COMPLICATION_TYPE_STEPS
    ];
    private var _stats as Dictionary<Complications.Type, Stat>;

    function initialize(store as ComplicationStore) {
        _store = store;
        _stats = {
            Complications.COMPLICATION_TYPE_BODY_BATTERY => new Stat(Rez.Drawables.BodyBatteryIcon, "", null),
            Complications.COMPLICATION_TYPE_BATTERY => new Stat(Rez.Drawables.BatteryIcon, "%", Rez.Drawables.BatteryChargingIcon),
            Complications.COMPLICATION_TYPE_STEPS => new Stat(Rez.Drawables.StepsIcon, "", null)
        } as Dictionary<Complications.Type, Stat>;
        for (var i = 0; i < _slots.size(); i++) {
            store.subscribe(_slots[i]);
        }
    }

    function draw(dc as Dc, top as Number) as Void {
        var count = _slots.size();
        var firstX = dc.getWidth() / 2 - (count - 1) * SLOT_PITCH / 2;

        for (var i = 0; i < count; i++) {
            var type = _slots[i];
            var stat = _stats[type] as Stat;
            var centerX = firstX + i * SLOT_PITCH;
            var icon = iconOf(stat);
            dc.drawBitmap2(centerX - icon.getWidth() / 2, top, icon, {:tintColor => Colors.SUBTLE_FOREGROUND});
            var value = _store.value(type);
            var numberTop = top + icon.getHeight() + ICON_GAP;
            if (value == null) {
                drawNumber(dc, centerX, numberTop, MISSING_VALUE, "");
            } else {
                drawNumber(dc, centerX, numberTop, format(value), stat.unit);
            }
        }
    }

    private function iconOf(stat as Stat) as BitmapType {
        var chargingIcon = stat.chargingIcon;
        if (chargingIcon != null && System.getSystemStats().charging) {
            return chargingIcon;
        }
        return stat.icon;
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

        dc.setColor(Colors.MAIN_FOREGROUND, Graphics.COLOR_TRANSPARENT);
        dc.drawText(x, top, NUMBER_FONT, value, Graphics.TEXT_JUSTIFY_LEFT);
        dc.setColor(Colors.SUBTLE_FOREGROUND, Graphics.COLOR_TRANSPARENT);
        dc.drawText(x + valueWidth, top, NUMBER_FONT, unit, Graphics.TEXT_JUSTIFY_LEFT);
    }
}
