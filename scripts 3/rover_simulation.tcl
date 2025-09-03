# Implementation of the Rover
namespace ensemble create rover {
    ensemble configure -map {
        move {::rover::move}
        rotate {::rover::rotate}
        sense {::rover::sense}
        set_target {::rover::set_target}
    }
}

namespace eval ::rover {
    variable current_location {0 0}
    variable target_location {0 0}
    variable orientation 0

    proc move {direction} {
        if {$direction eq "forward"} {
            # Move the rover forward one step
            set x [lindex $rover::current_location 0]
            set y [lindex $rover::current_location 1]

            switch rover::orientation {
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
            }
            set rover::current_location [list $x $y]
            puts "Rover location is now $rover::current_location"
            return 1 ;# Return 1 if movement was completed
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

            switch rover::orientation {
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

            return 1 ;# Return 1 if rotation was completed
        } elseif {$direction eq "counterclockwise"} {
            # Rotate the rover counterclockwise 90 degrees

            switch rover::orientation {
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

            return 1 ;# Return 1 if rotation was completed
        }
        return 0 ;# Return 0 if invalid direction
    }

    proc sense {location} {
        if {$location eq "front"} {
            # Sense for obstacles in the front
            # Implement your logic here
            return 1 ;# Return 1 if obstacles detected
        } elseif {$location eq "left"} {
            # Sense for obstacles on the left
            # Implement your logic here
            return 1 ;# Return 1 if obstacles detected
        } elseif {$location eq "right"} {
            # Sense for obstacles on the right
            # Implement your logic here
            return 1 ;# Return 1 if obstacles detected
        }
        return 0 ;# Return 0 if invalid location
    }

    proc set_target {x y} {
        # Set the target location for the rover
        set ::rover::target_location [list $x $y]
    }
}

# Implementation of the Environment
namespace ensemble create environment {
    ensemble configure -map {
        create          {::environment::create}
        add_obstacle    {::environment::add_obstacle}
        update_rover    {::environment::update_rover}
        is_transitable  {::environment::is_transitable}
    }
}

namespace eval ::environment {
    variable exploration_area 0
    variable obstacles [dict create]
    variable rover_location {0 0}

    proc create {size} {
        # Create the exploration area
        set ::environment::exploration_area $size
        set ::environment::rover_location {0 0}
    }

    proc add_obstacle {obstacle} {
        # Add an obstacle to the exploration area
        dict set ::environment::obstacles $obstacle 1
    }

    proc update_rover {x y} {
        # Update the rover's location
        if {abs($x - [lindex $::environment::rover_location 0]) == 1 && abs($y - [lindex $::environment::rover_location 1]) == 1} {
            # Move the rover only one step at a time
            set ::environment::rover_location [list $x $y]
        } else {
            error "Invalid rover movement"
        }
    }

    proc is_transitable {x y} {
        # Check if the given square is transitable
        if {$x < 0 || $y < 0 || $x >= $::environment::exploration_area || $y >= $::environment::exploration_area} {
            return 0 ;# Out-of-exploration area is not transitable
        }
        set obstacle [dict get $::environment::obstacles [list $x $y]]
        if {$obstacle eq "1"} {
            return 0 ;# Obstacle detected, not transitable
        }
        return 1 ;# Square is transitable
    }
}


rover move forward ;# Move the rover forward one step
rover rotate clockwise ;# Rotate the rover clockwise 90 degrees
rover move forward ;# Move the rover forward one step
