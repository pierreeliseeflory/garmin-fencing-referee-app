import Toybox.Lang;
import Toybox.WatchUi;

class fencing_refereeDelegate extends WatchUi.BehaviorDelegate {
    var view;
    var points = {
    "red" => 0,
    "green" => 0,
    };
    var cards_red = {
    "red" => 0,
    "yellow" => 0,
    };
    var cards_green = {
    "red" => 0,
    "yellow" => 0,
    };

    function initialize(_view) {
        view = _view;
        BehaviorDelegate.initialize();
    }

    function reset() {
        points.put("red", 0);
        points.put("green", 0);
        cards_red.put("red", 0);
        cards_red.put("yellow", 0);
        cards_green.put("red", 0);
        cards_green.put("yellow", 0);
        WatchUi.requestUpdate();
    }


    function onMenu() as Boolean {
        WatchUi.pushView(new Rez.Menus.MainMenu(), new fencing_refereeMenuDelegate(), WatchUi.SLIDE_UP);
        return true;
    }

    function onClickRedPoints() as Void {
        points.put("red", points.get("red")+1);
        var points_counter = view.findDrawableById("points_red");
        points_counter.setText(points.get("red").toString());
    }

    function onClickGreenPoints() as Void {
        points.put("green", points.get("green")+1);
        var points_counter = view.findDrawableById("points_green");
        points_counter.setText(points.get("green").toString());
    }

    function onClickTimer() as Void {
        timer.toggle();
    }

    function onClickGreenYellowCard() as Void {
        cards_green.put("yellow", cards_green.get("yellow")+1);
        var cards_counter = view.findDrawableById("yellowcards_green");
        cards_counter.setText(cards_green.get("yellow").toString());
    }

    function onClickGreenRedCard() as Void {
        cards_green.put("red", cards_green.get("red")+1);
        var cards_counter = view.findDrawableById("redcards_green");
        cards_counter.setText(cards_green.get("red").toString());
    }

    function onClickRedYellowCard() as Void {
        cards_red.put("yellow", cards_red.get("yellow")+1);
        var cards_counter = view.findDrawableById("yellowcards_red");
        cards_counter.setText(cards_red.get("yellow").toString());
    }

    function onClickRedRedCard() as Void {
        cards_red.put("red", cards_red.get("red")+1);
        var cards_counter = view.findDrawableById("redcards_red");
        cards_counter.setText(cards_red.get("red").toString());
    }

    function onClickCounter(counter as Text, side as Text) as Void {
        scoreBoard.increment(counter, side);
        var count = scoreBoard.getCounter(counter, side);
        // Text + Text is no longer accepted by the compiler; build the drawable id instead.
        view.findDrawableById(Lang.format("$1$$2$", [counter, side])).setText(count.toString());
    }
}
