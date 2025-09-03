package require Tk

wm title . "Entry data"

label .label1 -text "Exploration area size:" -padx 0
pack .label1 -side left

entry .text1 -width 20 -relief sunken -textvariable text1
pack .text1 -side left -fill x -expand true

button .run1 -text "OK" -command captureArea
pack .run1 -side right -padx 20 -pady 10


proc captureArea {} {
   global text1
   if {[info exists text1] && [string is integer $text1] && $text1 != "" } {
      puts "Exploration area size = $text1 x $text1"
   } else {
      puts "ERROR: invalid area"
   }
}


