# Implementation of the Rover
namespace eval ::rover {

    namespace ensemble create -map {
        move {::rover::move}
        rotate {::rover::rotate}
        sense {::rover::sense}
        set_target {::rover::set_target}
    }

    variable current_location {0 0}
    variable target_location {0 0}
    variable orientation 0

    proc move {direction} {
        if {$direction eq "forward"} {
            # Move the rover forward one step
            set x [lindex $rover::current_location 0]
            set y [lindex $rover::current_location 1]

            switch $rover::orientation {
                0 {
                    incr x
                }
                90 {
                    incr y
                }
                180 {
                    incr x -1
                }
                270 {
                    incr y -1
                }
                default {
                    puts "ERROR: Unkown orientation"
                }
            }
            set rover::current_location [list $x $y]
            puts "ROVER: moving to $rover::current_location"
            return [environment::update_rover $rover::current_location] 
        } elseif {$direction eq "backward"} {
            # Move the rover backward one step
            # Implement your logic here
            return 0 ;# Return 1 if movement was completed
        }
        return 0 ;# Return 0 if invalid direction
    }

    proc rotate {direction} {
        if {$direction eq "clockwise"} {
            # Rotate the rover clockwise 90 degrees

            switch $rover::orientation {
                0 {
                    set rover::orientation 90
                }
                90 {
                    set rover::orientation 180
                }
                180 {
                    set rover::orientation 270
                }
                270 {
                    set rover::orientation 0
                }
            }
            puts "ROVER: rotating to $rover::orientation degrees"
            return 1 ;# Return 1 if rotation was completed
        } elseif {$direction eq "counterclockwise"} {
            # Rotate the rover counterclockwise 90 degrees

            switch $rover::orientation {
                0 {
                    set rover::orientation 270
                }
                90 {
                    set rover::orientation 0
                }
                180 {
                    set rover::orientation 90
                }
                270 {
                    set rover::orientation 180
                }
            }
            puts "ROVER: orientation is now $rover::orientation"
            return 1 ;# Return 1 if rotation was completed
        }
        return 0 ;# Return 0 if invalid direction
    }

    proc sense {location} {
        set x [lindex $rover::current_location 0]
        set y [lindex $rover::current_location 1]

        if {$location eq "front"} {
            # Sense for obstacles in the front

            switch $rover::orientation {
                0 {
                    set coord [list [expr $x + 1] $y ]
                }
                90 {
                    set coord [list $x [expr $y + 1] ]
                }
                180 {
                    set coord [list [expr $x - 1] $y ]
                }
                270 {
                    set coord [list $x [expr $y - 1] ]
                }
            }

        } elseif {$location eq "left"} {
            # Sense for obstacles on the left

            switch $rover::orientation {
                0 {
                    set coord [list $x [expr $y + 1] ]
                }
                90 {
                    set coord [list [expr $x - 1] $y ]
                }
                180 {
                    set coord [list $x [expr $y - 1] ]
                }
                270 {
                    set coord [list [expr $x + 1] $y]
                }
            }


        } elseif {$location eq "right"} {
            # Sense for obstacles on the right

            switch $rover::orientation {
                0 {
                    set coord [list $x [expr $y - 1] ]
                }
                90 {
                    set coord [list [expr $x + 1] $y ]
                }
                180 {
                    set coord [list $x [expr $y + 1] ]
                }
                270 {
                    set coord [list [expr $x - 1] $y]
                }
            }

        }
        puts "ROVER: Scanning coord $coord"
        return [environment::is_transitable $coord]
    }

    proc set_target {x y} {
        # Set the target location for the rover
        set ::rover::target_location [list $x $y]
    }
}

# Implementation of the Environment
namespace eval ::environment {

    namespace ensemble create -map {
            create          {::environment::create}
            add_obstacle    {::environment::add_obstacle}
            update_rover    {::environment::update_rover}
            is_transitable  {::environment::is_transitable}
    }

    variable exploration_area 0
    variable obstacles {}
    variable rover_location {0 0}

    proc create {size} {
        # Create the exploration area
        set ::environment::exploration_area $size
        set ::environment::rover_location {0 0}
        puts "ENVIRONMENT: created exploration area of $size x $size"
    }

    proc add_obstacle {llx lly {urx ""} {ury ""}} {
        # Add an obstacle to the exploration area
        if {$urx == "" || $ury == ""} {
            puts "ENVIRONMENT: Adding obstacle at $llx,$lly"
            lappend environment::obstacles [list $llx $lly]
        } else {
            puts "ENVIRONMENT: Adding obstacle from $llx,$lly to $urx,$ury"
            for {set xi $llx} {$xi <= $urx} {incr xi} {
                for {set yi $lly} {$yi <= $ury} {incr yi} {
                    lappend environment::obstacles [list $xi $yi]
                }                
            }
        }
    }

    proc update_rover {coord} {
        set x [lindex $coord 0]
        set y [lindex $coord 1]
        # Check that the rover moved only 1 square
        set current_x [lindex $environment::rover_location 0]
        set current_y [lindex $environment::rover_location 1]
        if {[expr {abs($x - $current_x) + abs($y - $current_y)}] != 1} {
            puts "ENVIRONMENT ERROR: forbidden movement"
            return 0
        }

        if {$x > $environment::exploration_area || $y > $environment::exploration_area} {
            puts "ENVIRONMENT ERROR: forbidden location"
            return 1
        }

        if {$coord in $environment::obstacles} {
            puts "ENVIRONMENT ERROR: Rover crash!!!"
            return 1
        }       

        # Update the rover's location
        set ::environment::rover_location $coord
        puts "ENVIRONMENT: rover location is now $environment::rover_location"
        return 1
    }

    proc is_transitable {coord} {
        # Check if the given square is transitable
        if {$coord in $environment::obstacles} {
            puts "ENVIRONMENT: coordinate $coord is not transitable"
            return 0
        }
        puts "ENVIRONMENT: coordinate $coord is transitable"
        return 1
    }
}

puts "> Create exploration area of 5x5"
environment create 5

# Hook rover's movement to the environment
# Move the rover and confirm environment acknowledges the new location
puts "> Move rover to 1,0"
rover move forward

puts "> Add one obstacle from 3,0 to 4,1"
environment add_obstacle 3 0 4 1

puts "> Scan front"
rover sense front

puts "> Move forward"
rover move forward

puts "> Scan front"
rover sense front

puts "> Move forward"
rover move forward