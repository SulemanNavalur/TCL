package require Tk

wm title . "Multiline data"

label .label1 -text "Obstacles: " -padx 0
pack .label1 -side left

text .text1 -width 20 -height 10 -relief sunken 
pack .text1 -side left -fill x -expand true

button .run1 -text "OK" -command captureObstacles

pack .run1 -side right -padx 20 -pady 10


proc captureObstacles {} {
   global text1
   set lines [.text1 get 1.0 end]
   foreach line [split $lines "\n"]  {
      if {$line != ""} {
         puts "Add obstacles here: $line"
      }
   }
}


