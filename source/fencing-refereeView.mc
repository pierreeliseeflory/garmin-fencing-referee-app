import Toybox.Graphics;
import Toybox.WatchUi;
import Toybox.Lang;

class fencing_refereeView extends WatchUi.View {

    var cards;

    function initialize() {
        View.initialize();

        cards = new Rez.Drawables.cards();

        timer = new fencingTimer();
        scoreBoard = new fencingScoreBoard();

    }

    // Load your resources here
    function onLayout(dc as Dc) as Void {
        System.println( "fencing-refereeView.onLayout(dc)" );
        setLayout(Rez.Layouts.MainLayout(dc));
    }

    // Called when this View is brought to the foreground. Restore
    // the state of this View and prepare it to be shown. This includes
    // loading resources into memory.
    function onShow() as Void {
        System.println( "fencing-refereeView.onShow" );

  
        var timeString = Lang.format("$1$:$2$:$3$", [timer.prettyRemainingTime.get("minutes"), timer.prettyRemainingTime.get("seconds"), timer.prettyRemainingTime.get("hundredths")]);
        (self.findDrawableById("timer") as WatchUi.Text).setText(timeString);
        var green = (self.findDrawableById("points_green") as Text);
        green.setText("0");
        var red = (self.findDrawableById("points_red") as Text);
        red.setText("0");
    }

    // Update the view
    function onUpdate(dc as Dc) as Void {
        System.println( "fencing-refereeView.onUpdate" );
        
        // Call the parent onUpdate function to redraw the layout

        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
        dc.clear();
        View.onUpdate(dc);

        var timeString = Lang.format("$1$:$2$:$3$", [timer.prettyRemainingTime.get("minutes"), timer.prettyRemainingTime.get("seconds"), timer.prettyRemainingTime.get("hundredths")]);
        (self.findDrawableById("timer") as WatchUi.Text).setText(timeString);

        var runningTimeString = Lang.format("$1$:$2$:$3$", [timer.prettyRunningTime.get("minutes"), timer.prettyRunningTime.get("seconds"), timer.prettyRunningTime.get("hundredths")]);
        (self.findDrawableById("timer_point") as WatchUi.Text).setText(runningTimeString);

        // cards.draw(dc);
        drawReferenceLines(dc);

    }

    // Called when this View is removed from the screen. Save the
    // state of this View here. This includes freeing resources from
    // memory.
    function onHide() as Void {
    }

    function onClickRedPoints() as Void {
        System.println( "fencing-refereeView.onClickRedPoints" );
    }




    private function drawReferenceLines(dc as Dc) as Void {
        var WIDTH= dc.getWidth();
        var HEIGHT = dc.getHeight();

        dc.setPenWidth(1);
        
        dc.setColor(Graphics.COLOR_RED, Graphics.COLOR_TRANSPARENT);
        dc.drawRectangle(0.2*WIDTH, 0.1*HEIGHT, 0.6*WIDTH,  0.8*HEIGHT );
        dc.setColor(Graphics.COLOR_DK_GREEN, Graphics.COLOR_TRANSPARENT);
        dc.drawRectangle(0.15*WIDTH, 0.15*HEIGHT, 0.7*WIDTH,  0.7*HEIGHT );
        dc.setColor(Graphics.COLOR_BLUE, Graphics.COLOR_TRANSPARENT);
        dc.drawRectangle(0.1*WIDTH, 0.2*HEIGHT, 0.8*WIDTH,  0.6*HEIGHT );
        dc.setColor(Graphics.COLOR_YELLOW, Graphics.COLOR_TRANSPARENT);
        dc.drawRectangle(0.05*WIDTH, 0.3*HEIGHT, 0.9*WIDTH,  0.4*HEIGHT );

        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_WHITE);

        dc.drawLine(0.3333*WIDTH, 0 , 0.3333*WIDTH, HEIGHT );
        dc.drawLine(0.6666*WIDTH, 0 , 0.6666*WIDTH, HEIGHT );

        dc.drawLine(0, 0.3333*HEIGHT , WIDTH, 0.3333*HEIGHT );
        dc.drawLine(0, 0.6666*HEIGHT , WIDTH, 0.6666*HEIGHT );

        dc.drawLine(0.5*WIDTH, 0, 0.5*WIDTH, 1*HEIGHT);
        dc.drawLine(0, 0.5*HEIGHT, 1*WIDTH, 0.5*HEIGHT);
    }

}
