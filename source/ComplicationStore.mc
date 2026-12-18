import Toybox.Complications;
import Toybox.Lang;

class ComplicationStore {

    private var _complications as Dictionary<Complications.Type, Complications.Complication or Null> = {};

    function initialize() {
        Complications.registerComplicationChangeCallback(method(:onComplicationChanged));
    }

    function subscribe(type as Complications.Type) as Void {
        var id = new Complications.Id(type);
        _complications[type] = read(id);
        try {
            Complications.subscribeToUpdates(id);
        } catch (e instanceof Complications.ComplicationNotFoundException) {
        } catch (e instanceof Lang.OperationNotAllowedException) {
        }
    }

    function value(type as Complications.Type) as Complications.Value or Null {
        var complication = _complications[type];
        return complication == null ? null : complication.value;
    }

    function unit(type as Complications.Type) as Complications.Unit or String or Null {
        var complication = _complications[type];
        return complication == null ? null : complication.unit;
    }

    function onComplicationChanged(id as Complications.Id) as Void {
        _complications[id.getType()] = read(id);
    }

    private function read(id as Complications.Id) as Complications.Complication or Null {
        try {
            return Complications.getComplication(id);
        } catch (e instanceof Complications.ComplicationNotFoundException) {
            return null;
        }
    }
}
