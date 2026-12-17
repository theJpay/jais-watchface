import Toybox.Application;
import Toybox.Graphics;
import Toybox.Lang;

module Settings {

    const ACCENT_COLORS as Array<ColorType> = [
        0xD6CFCE,
        0xE78A8C,
        0xCE8A63,
        0xCEAE6B,
        0xA5CFBD,
        0x52B6AD,
        0x6BAED6,
        0xB5AEE7,
        0xD692BD
    ];
    const DEFAULT_ACCENT_INDEX = 5;

    function accentColor() as ColorType {
        var index = DEFAULT_ACCENT_INDEX;
        var value = Application.Properties.getValue("Accent");
        if (value instanceof Number && value >= 0 && value < ACCENT_COLORS.size()) {
            index = value;
        }
        return ACCENT_COLORS[index];
    }
}
