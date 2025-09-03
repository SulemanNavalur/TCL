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
            puts "ROVER: location is now $rover::current_location"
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
            puts "ROVER: orientation is now $rover::orientation"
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
namespace eval ::environment {

    namespace ensemble create -map {
            create          {::environment::create}
            add_obstacle    {::environment::add_obstacle}
            update_rover    {::environment::update_rover}
            is_transitable  {::environment::is_transitable}
    }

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
    }

    proc update_rover {x y} {
        # Update the rover's location
    }

    proc is_transitable {x y} {
        # Check if the given square is transitable
    }
}

# Try some of the rover's functions
puts "Move rover forward"
rover move forward ;# Move the rover forward one step
puts "Rotate rover clockwise"
rover rotate clockwise ;# Rotate the rover clockwise 90 degrees
puts "Move rover forward"
rover move forward ;# Move the rover forward one step
