import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

class ComplicationRow {

    private const SLOT_WIDTH = 92;
    private const SLOT_GAP = 22;
    private const ICON_GAP = 8;
    private const ICON_COLOR as ColorType = 0x8C8C8C;
    private const UNIT_COLOR as ColorType = 0x8C8C8C;
    private const NUMBER_FONT = Graphics.FONT_XTINY;

    private var _icons as Array<BitmapResource>;

    // Placeholders until the data topic.
    private var _values as Array<String> = ["58", "72", "6482"];
    private var _units as Array<String> = ["", "%", ""];

    function initialize() {
        _icons = [
            WatchUi.loadResource(Rez.Drawables.BodyBatteryIcon) as BitmapResource,
            WatchUi.loadResource(Rez.Drawables.BatteryIcon) as BitmapResource,
            WatchUi.loadResource(Rez.Drawables.StepsIcon) as BitmapResource
        ];
    }

    function draw(dc as Dc, top as Number) as Void {
        var count = _icons.size();
        var rowWidth = count * SLOT_WIDTH + (count - 1) * SLOT_GAP;
        var left = (dc.getWidth() - rowWidth) / 2;

        for (var i = 0; i < count; i++) {
            var centerX = left + i * (SLOT_WIDTH + SLOT_GAP) + SLOT_WIDTH / 2;
            var icon = _icons[i];
            dc.drawBitmap2(centerX - icon.getWidth() / 2, top, icon, {:tintColor => ICON_COLOR});
            drawNumber(dc, centerX, top + icon.getHeight() + ICON_GAP, _values[i], _units[i]);
        }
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
