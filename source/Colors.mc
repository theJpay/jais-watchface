import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;

module Colors {

    const BACKGROUND as ColorType = Graphics.COLOR_BLACK;
    const MAIN_FOREGROUND as ColorType = Graphics.COLOR_WHITE;
    const SUBTLE_FOREGROUND as ColorType = 0x8C8C8C;

    function mix(color as ColorType, background as ColorType, amount as Float) as Number {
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
}
