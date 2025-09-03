package require Tk

wm title . "Simple canvas full"


label .label1 -text "Exploration area size:" -padx 0
pack .label1 -side left

entry .entry1 -width 20 -relief sunken -textvariable size
pack .entry1 -side left -fill x -expand false

label .label2 -text "Obstacles: " -padx 0
pack .label2 -side left

text .text1 -width 20 -height 10 -relief sunken 
pack .text1 -side left -fill x -expand true

button .button1 -text "OK" -command startSimulation

pack .button1 -side right -padx 20 -pady 10


proc startSimulation {} {

	uplevel {

		if {[info exists size] && [string is integer $size] && $size != "" } {
			puts "Exploration area size = $size x $size"
		} else {
			puts "ERROR: invalid area"
		}

	   	set lines [.text1 get 1.0 end]
	   	foreach line [split $lines "\n"]  {
	    	if {$line != ""} {
	        	puts "Add obstacles here: $line"
	     	}
	   	}
	   	pack forget .label1
	   	pack forget .label2
	   	pack forget .entry1
	   	pack forget .text1
	   	pack forget .button1 

	   	# Create the exploration area
		canvas .canvas1 -width ${size}i -height ${size}i
		pack .canvas1 -fill both -expand true
		.canvas1 create rectangle 1i 1i 2i 2i -fill red
		.canvas1 create bitmap 5.8i 5.8i -bitmap questhead
		set rover1 [.canvas1 create poly -0.125i 0.125i -0.125i -0.125i 0.3i 0 -fill blue]
		.canvas1 move $rover1 0.5i 0.5i

	}

}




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

# Function to rotate the triangle
proc moveRoverRight {} {
    uplevel {
    	.canvas1 move $rover1 1i 0	
    }
    
}

proc moveRoverLeft {} {
    global rover1
    .canvas1 move $rover1 -1i 0
}

proc moveRoverUp {} {
    global rover1
    .canvas1 move $rover1 0 1i
}

proc moveRoverDown {} {
    global rover1
    .canvas1 move $rover1 0 -1i
}