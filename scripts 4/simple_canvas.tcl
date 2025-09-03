package require Tk

wm title . "Simple canvas"

canvas .canvas1 -width 6i -height 6i
pack .canvas1 -fill both -expand true
.canvas1 create rectangle 1i 1i 2i 2i -fill red


