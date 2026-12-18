import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;

module Colors {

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
