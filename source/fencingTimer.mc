using Toybox.Timer;
using Toybox.System;
using Toybox.WatchUi as Ui;
using Toybox.Attention;
using Toybox.Lang;


const MINUTE = 60*10;

class fencingTimer {
  var remainingTime = 0;
  var runningTime = 0;
  var prettyRemainingTime = {
    "minutes" => 0,
    "seconds" => 0,
    "hundredths" => 0
  };
  var prettyRunningTime = {
    "minutes" => 0,
    "seconds" => 0,
    "hundredths" => 0
  };
  var updater;
  const interval = 1;
  private const boutDuration = 3*2*10;

  var running = false;

  function initialize() {
    remainingTime = boutDuration;
    runningTime = 0;
    setTime(remainingTime, prettyRemainingTime);
    setTime(runningTime, prettyRunningTime);
    updater = new Timer.Timer();
    running = false;
  }

  function reset() {
    updater.stop();
    initialize();
    Ui.requestUpdate();
  }


  function dring() as Void {
    System.println("dring");
    if (Attention has :playTone) {
      Attention.playTone(Attention.TONE_LOUD_BEEP);
    }

    // Use an array of ToneProfile objects to build and play a custom tone
    if (Attention has :ToneProfile) {
      var toneProfile =
      [
        new Attention.ToneProfile( 2500, 250),
        new Attention.ToneProfile( 5000, 250),
        new Attention.ToneProfile(10000, 250),
        new Attention.ToneProfile( 5000, 250),
        new Attention.ToneProfile( 2500, 250),
      ];
      Attention.playTone({:toneProfile=>toneProfile});
    }
  }

  function finalStop() as Void {
    System.println("end of counter");
    updater.stop();
    running = false;
    remainingTime = 0;
    dring();
  }

  function toggle() as Void {
    if (running) {
      updater.stop();
      running = false;
    } else {
      if (remainingTime > 0) {
        running = true;
        runningTime = 0;
        updater.start(method(:update), interval, true);
      }
    }
  }


  function update() as Void {
    remainingTime -= interval;
    runningTime += interval;

    setTime(remainingTime, prettyRemainingTime);
    setTime(runningTime, prettyRunningTime);

    if( remainingTime <= 0  ) {
      finalStop();
    } else if (runningTime >= MINUTE) {
      dring();
    }

    Ui.requestUpdate();

  }

  function setTime(time as Lang.Number, counter as Lang.Dictionary) as Void {
    var prettyTime = prettifyTime(time);
    counter.put("minutes", prettyTime[0]);
    counter.put("seconds", prettyTime[1]);
    counter.put("hundredths", prettyTime[2]);
  }
}

function prettifyTime(time) as [Lang.Number, Lang.Number, Lang.Number] {
  var minutes = time/(60*10);
  var seconds = time%(60*10)/10;
  var tenths = time%10;
  return  [minutes, seconds, tenths];
}
