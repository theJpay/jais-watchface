import Toybox.Complications;
import Toybox.Lang;

module StatFormat {

    const MISSING_VALUE = "--";

    function value(value as Complications.Value or Null) as String {
        if (value == null) {
            return MISSING_VALUE;
        }
        if (value instanceof Float || value instanceof Double) {
            return ((value * 10).toNumber() / 10.0).format("%.1f");
        }
        return value.toString();
    }

    function unit(value as Complications.Value or Null, unit as Complications.Unit or String or Null, showsUnit as Boolean) as String or Null {
        if (showsUnit && value != null && unit instanceof String) {
            return unit;
        }
        return null;
    }
}
