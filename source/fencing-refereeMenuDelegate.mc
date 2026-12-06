import Toybox.Lang;
import Toybox.System;
import Toybox.WatchUi;

class fencing_refereeMenuDelegate extends WatchUi.MenuInputDelegate {

    function initialize() {
        MenuInputDelegate.initialize();
    }

    function onMenuItem(item as Symbol) as Void {
        if (item == :reset) {
            timer.reset();
        }
    }

}
