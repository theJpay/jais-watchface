import Toybox.Complications;
import Toybox.Lang;

class ComplicationStore {

    private var _values as Dictionary<Complications.Type, Complications.Value or Null> = {};

    function initialize() {
        Complications.registerComplicationChangeCallback(method(:onComplicationChanged));
    }

    function subscribe(type as Complications.Type) as Void {
        var id = new Complications.Id(type);
        _values[type] = read(id);
        try {
            Complications.subscribeToUpdates(id);
        } catch (e instanceof Complications.ComplicationNotFoundException) {
        } catch (e instanceof Lang.OperationNotAllowedException) {
        }
    }

    function value(type as Complications.Type) as Complications.Value or Null {
        return _values[type];
    }

    function onComplicationChanged(id as Complications.Id) as Void {
        _values[id.getType()] = read(id);
    }

    private function read(id as Complications.Id) as Complications.Value or Null {
        try {
            return Complications.getComplication(id).value;
        } catch (e instanceof Complications.ComplicationNotFoundException) {
            return null;
        }
    }
}
