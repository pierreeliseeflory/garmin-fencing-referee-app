import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;

var timer;
var scoreBoard;

class fencing_refereeApp extends Application.AppBase {

    function initialize() {
        AppBase.initialize();
    }

    // onStart() is called on application start up
    function onStart(state as Dictionary?) as Void {
        System.println( "Hello Monkey C!" );
    }

    // onStop() is called when your application is exiting
    function onStop(state as Dictionary?) as Void {
        System.println( "Bye Monkey C!" );
    }

    // Return the initial view of your application here
    function getInitialView() as [Views] or [Views, InputDelegates] {
        var view = new fencing_refereeView();
        return [ view, new fencing_refereeDelegate(view) ];
    }

}

function getApp() as fencing_refereeApp {
    return Application.getApp() as fencing_refereeApp;
}
