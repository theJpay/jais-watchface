import Toybox.Complications;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;

class ComplicationRow {

    private const SLOT_PITCH = 100;
    private const ICON_GAP = 8;
    private const NUMBER_FONT = Graphics.FONT_XTINY;
    private const ICON_OPTIONS = {:tintColor => Colors.SUBTLE_FOREGROUND};

    private var _store as ComplicationStore;
    private var _slots as Array<Complications.Type> = [
        Complications.COMPLICATION_TYPE_BODY_BATTERY,
        Complications.COMPLICATION_TYPE_BATTERY,
        Complications.COMPLICATION_TYPE_STEPS
    ];
    private var _stats as Dictionary<Complications.Type, Stat>;
    private var _firstX as Number;
    private var _iconSize as Number;

    function initialize(store as ComplicationStore) {
        _store = store;
        _stats = {
            Complications.COMPLICATION_TYPE_BODY_BATTERY => new Stat(Rez.Drawables.BodyBatteryIcon, false, null),
            Complications.COMPLICATION_TYPE_BATTERY => new Stat(Rez.Drawables.BatteryIcon, true, Rez.Drawables.BatteryChargingIcon),
            Complications.COMPLICATION_TYPE_STEPS => new Stat(Rez.Drawables.StepsIcon, true, null)
        } as Dictionary<Complications.Type, Stat>;
        for (var i = 0; i < _slots.size(); i++) {
            store.subscribe(_slots[i]);
        }
        _firstX = System.getDeviceSettings().screenWidth / 2 - (_slots.size() - 1) * SLOT_PITCH / 2;
        _iconSize = (_stats[_slots[0]] as Stat).icon.getHeight();
    }

    function draw(dc as Dc, top as Number) as Void {
        var numberTop = top + _iconSize + ICON_GAP;

        for (var i = 0; i < _slots.size(); i++) {
            var type = _slots[i];
            var stat = _stats[type] as Stat;
            var centerX = _firstX + i * SLOT_PITCH;
            dc.drawBitmap2(centerX - _iconSize / 2, top, iconOf(stat), ICON_OPTIONS);
            var value = _store.value(type);
            drawNumber(dc, centerX, numberTop, StatFormat.value(value), StatFormat.unit(value, _store.unit(type), stat.showsUnit));
        }
    }

    private function iconOf(stat as Stat) as BitmapType {
        var chargingIcon = stat.chargingIcon;
        if (chargingIcon != null && System.getSystemStats().charging) {
            return chargingIcon;
        }
        return stat.icon;
    }

    private function drawNumber(dc as Dc, centerX as Number, top as Number, value as String, unit as String or Null) as Void {
        var valueWidth = dc.getTextWidthInPixels(value, NUMBER_FONT);
        var unitWidth = unit == null ? 0 : dc.getTextWidthInPixels(unit, NUMBER_FONT);
        var x = centerX - (valueWidth + unitWidth) / 2;

        dc.setColor(Colors.MAIN_FOREGROUND, Graphics.COLOR_TRANSPARENT);
        dc.drawText(x, top, NUMBER_FONT, value, Graphics.TEXT_JUSTIFY_LEFT);
        if (unit != null) {
            dc.setColor(Colors.SUBTLE_FOREGROUND, Graphics.COLOR_TRANSPARENT);
            dc.drawText(x + valueWidth, top, NUMBER_FONT, unit, Graphics.TEXT_JUSTIFY_LEFT);
        }
    }
}
