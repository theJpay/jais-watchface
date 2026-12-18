import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

class Stat {

    var icon as BitmapType;
    var unit as String;
    var chargingIcon as BitmapType or Null;

    function initialize(icon as ResourceId, unit as String, chargingIcon as ResourceId or Null) {
        self.icon = WatchUi.loadResource(icon) as BitmapType;
        self.unit = unit;
        self.chargingIcon = chargingIcon == null ? null : WatchUi.loadResource(chargingIcon) as BitmapType;
    }
}
