import Toybox.Lang;
import Toybox.WatchUi;


class fencingScoreBoard {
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

    function reset() {
        points.put("red", 0);
        points.put("green", 0);
        cards_red.put("red", 0);
        cards_red.put("yellow", 0);
        cards_green.put("red", 0);
        cards_green.put("yellow", 0);
        WatchUi.requestUpdate();
    }

    function getCounter(counter as Text, side as Text) as Number {
        if (counter == "score") {
            return points.get(side);
        } else if (counter == "cards_green") {
            return cards_green.get(side);
        } else if (counter == "cards_red") {
            return cards_red.get(side);
        }
        // The compiler requires every path to return a value; an unknown
        // counter name used to fall off the end and return an invalid value.
        return 0;
    }

    function increment(counter as Text, side as Text) {
        if (counter == "score") {
            points.put(side, points.get(side)+1);
        } else if (counter == "cards_green") {
            cards_green.put(side, cards_green.get(side)+1);
        } else if (counter == "cards_red") {
            cards_red.put(side, cards_red.get(side)+1);
        }
    }

}