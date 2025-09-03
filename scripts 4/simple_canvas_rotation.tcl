
package require Tk

wm title . "Simple canvas"

canvas .canvas1 -width 6i -height 6i
pack .canvas1 -fill both -expand true
.canvas1 create rectangle 1i 1i 2i 2i -fill red
.canvas1 create bitmap 5.8i 5.8i -bitmap questhead

set rover1 [.canvas1 create poly -0.125i 0.125i -0.125i -0.125i 0.3i 0 -fill blue]

.canvas1 move $rover1 0.5i 0.5i


# Function to rotate the triangle
proc rotateRover {angle} {
    global rover1
    
    # Get the original coordinates of the triangle
    set originalCoords [.canvas1 coords $rover1]
    
    # Calculate the center point of the triangle
    set centerX 0
    set centerY 0
    foreach {x y} $originalCoords {
        set centerX [expr $centerX + $x]
        set centerY [expr $centerY + $y]
    }
    set centerX [expr {$centerX / 3.0}]
    set centerY [expr {$centerY / 3.0}]
    
    # Perform rotation transformation around the center point
    set rotatedCoords {}
    foreach {x y} $originalCoords {
        set radians [expr {$angle * acos(-1) / 180.0}]
        set newX [expr {($x - $centerX) * cos($radians) - ($y - $centerY) * sin($radians) + $centerX}]
        set newY [expr {($x - $centerX) * sin($radians) + ($y - $centerY) * cos($radians) + $centerY}]
        lappend rotatedCoords $newX $newY
    }
    
    # Update the coordinates of the triangle polygon
    .canvas1 coords $rover1 {*}$rotatedCoords
}



proc moveRoverX {} {
    global rover1
    .canvas1 move $rover1 1i 0
}

proc moveRoverY {} {
    global rover1
    .canvas1 move $rover1 0 1i
}