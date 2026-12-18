import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

class Stat {

    var icon as BitmapType;
    var showsUnit as Boolean;
    var chargingIcon as BitmapType or Null;

    function initialize(icon as ResourceId, showsUnit as Boolean, chargingIcon as ResourceId or Null) {
        self.icon = WatchUi.loadResource(icon) as BitmapType;
        self.showsUnit = showsUnit;
        self.chargingIcon = chargingIcon == null ? null : WatchUi.loadResource(chargingIcon) as BitmapType;
    }
}
