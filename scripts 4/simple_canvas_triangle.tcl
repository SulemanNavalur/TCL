package require Tk

wm title . "Simple polygon"

canvas .canvas1 -width 6i -height 6i
pack .canvas1 -fill both -expand true
.canvas1 create rectangle 1i 1i 2i 2i -fill red


set rover1 [.canvas1 create poly -0.125i 0.125i -0.125i -0.125i 0.3i 0 -fill blue]

.canvas move $rover1 3i 3i

