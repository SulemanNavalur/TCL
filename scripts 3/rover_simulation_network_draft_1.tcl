# cd "C:/Users/eguadamu/Videos/section III/scripts"
# Implementation of the Rover
namespace eval ::rover {

    namespace ensemble create -map {
        move {::rover::move}
        rotate {::rover::rotate}
        sense {::rover::sense}
        set_target {::rover::set_target}
        connect {::rover::connect}
    }

    variable netSocket {}
    variable current_location {0 0}
    variable target_location {0 0}
    variable orientation 0
    variable verbosity 0

    proc connect {host port} {
        set rover::netSocket [socket $host $port]
    }

    proc sendToEnvironment {command} {
        puts $rover::netSocket $command
        flush $rover::netSocket
        return [gets $rover::netSocket]
    }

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
            if {$rover::verbosity} { puts "ROVER: moving to $rover::current_location"}
            return [rover::sendToEnvironment "update_rover {$rover::current_location}"] 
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
            if {$rover::verbosity} { puts "ROVER: rotating to $rover::orientation degrees"}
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
            if {$rover::verbosity} { puts "ROVER: rotating to $rover::orientation degrees"}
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
        if {$rover::verbosity} { puts "ROVER: Scanning coord $coord"}
        return [rover::sendToEnvironment "is_transitable {$coord}"]
    }

    proc set_target {coord} {
        set x [lindex $coord 0]
        set y [lindex $coord 1]
        # Set the target location for the rover
        if {$rover::verbosity > 1} {puts "ROVER: target set to $coord"}
        set ::rover::target_location [list $x $y]
        rover::sendToEnvironment "set_target {$rover::target_location}"
    }
}

# Implementation of the Environment
namespace eval ::environment {

    namespace ensemble create -map {
            create          {::environment::create}
            add_obstacle    {::environment::add_obstacle}
            update_rover    {::environment::update_rover}
            is_transitable  {::environment::is_transitable}
            allow           {::environment::set_max_attempts}
            timeout         {::environment::set_timeout}
            set_target      {::environment::set_target}
            start           {::environment::start}
            stop            {::environment::stop}
    }

    variable exploration_area 5
    variable obstacles {}
    variable rover_location {0 0}
    variable target_location ""
    variable verbosity 0
    variable netSocket {}
    variable max_attempts 10
    variable max_time 60
    variable num_of_attempts 0
    variable simulation_done 0

    proc processRequest {sock} {

        if {[eof $sock]} {
            puts "ENVIRONMENT: Connection closed by client"
            close $sock
            set environment::simulation_done 1
            return
        }

        set request [gets $sock]
        if {$environment::verbosity} {puts "ENVIRONMENT: received request $request"}
        set result [eval $request]
        if {$environment::verbosity} {puts "ENVIRONMENT: result= $result"}
        puts $sock $result
        flush $sock
        incr environment::num_of_attempts
        puts "ENVIRONMENT: Number of attempts = $environment::num_of_attempts"
        puts "**************************************************"
        if {$environment::num_of_attempts >= $environment::max_attempts} {
            puts "ENVIRONMENT: Reached max number of attempts"
            environment::stop
        }
    }

    proc set_max_attempts {num} {
        set environment::max_attempts $num
    }

    proc set_max_time {num} {
        set environment::max_time $num
    }

    proc set_target {coord} {
        set environment::target_location $coord
    }

    proc start {port} {
        puts "ENVIRONMENT: Starting network socket on port $port"
        set environment::netSocket [socket -server environment::serverStart $port]
        fconfigure $environment::netSocket -blocking 0
        #set timeoutID [after [expr $environment::timeout*1000] {
            # Handle the timeout event
        #    puts "ENVIRONMENT: Reached max execution time"
        #    environment::stop
        #}]

        #fileevent $environment::netSocket readable environment::processRequest
        puts "ENVIRONMENT: waiting for rover's connection"
        vwait environment::simulation_done
        puts "ENVIRONMENT: Simulation finished"
    }

    proc serverStart {newSock addr port} {
        puts "ENVIRONMENT: Accepted new connection from $addr on port $port. Socket=$newSock"
        fconfigure $newSock -blocking 0
        fileevent $newSock readable [list environment::processRequest $newSock]
    }

    proc stop {} {
        puts "ENVIRONMENT:: Stoping server"
        set environment::simulation_done 1
    }

    proc create {size} {
        # Create the exploration area
        set ::environment::exploration_area $size
        set ::environment::rover_location {0 0}
        if {$environment::verbosity} { puts "ENVIRONMENT: created exploration area of $size x $size"}
    }

    proc add_obstacle {llx lly {urx ""} {ury ""}} {
        # Add an obstacle to the exploration area
        if {$urx == "" || $ury == ""} {
            if {$environment::verbosity > 1} { puts "ENVIRONMENT: Adding obstacle at $llx,$lly"}
            lappend environment::obstacles [list $llx $lly]
        } else {
            if {$environment::verbosity > 1} { puts "ENVIRONMENT: Adding obstacle from $llx,$lly to $urx,$ury"}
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

        if {$environment::rover_location == $environment::target_location} {
            puts "ENVIRONMENT: rover has reached the target_location!"
            environment::stop
        }

        return 1
    }

    proc is_transitable {coord} {
        # Check if the given square is transitable
        if {$coord in $environment::obstacles} {
            if {$environment::verbosity} { puts "ENVIRONMENT: coordinate $coord is not transitable"}
            return 0
        }
        if {$environment::verbosity} { puts "ENVIRONMENT: coordinate $coord is transitable"}
        return 1
    }
}


### start simulation ###
puts "Choose if this instance is server or client"
set side [gets stdin]

if {$side == "server" || $side == "environment"} {

    ##########################
    # Environment setup
    set environment::verbosity 1
    puts "> Create exploration area of 5x5"
    environment create 5
    environment allow  30

    puts "> Add obstacles"
    environment add_obstacle 2 0 2 1

    puts "> Initialize socket and listen to requests"
    environment start 5001
    environment stop

}


if {$side == "client" || $side == "rover"} {

    ##########################
    # Rover's basic algorithm
    set rover::verbosity 1

    rover connect 127.0.0.1 5001

    puts "> Set target_location to 5,5"
    rover set_target {5 5}

    # Limit the trial to 10 attempts
    set attempt 0
    while {$attempt <= 10} {
        incr attempt
        puts "*********************************************"
        puts "ATTEMPT #$attempt"

        if {$rover::current_location == $rover::target_location } {
            puts "SUCCESS!!"
            break
        }

        # Define trajectory
        set current_x [lindex $rover::current_location 0 ]
        set current_y [lindex $rover::current_location 1 ]
        set target_x  [lindex $rover::target_location 0 ]
        set target_y  [lindex $rover::target_location 1 ]

        if {$target_x > $current_x } {
            # We have to move to the right
            while {$rover::orientation != 0} {
                rover rotate clockwise
            }
            if {[rover sense front]} {
                rover move forward
                continue
            }
            
        }

        if {$target_x < $current_x } {
            # We have to move to the right
            while {$rover::orientation != 180} {
                rover rotate clockwise
            }
            if {[rover sense front} {
                rover move forward
                continue   
            }

        }

        if {$target_y > $current_y } {
            # We have to move upwards
            while {$rover::orientation != 90} {
                rover rotate clockwise
            }
            if {[rover sense front]} {
                rover move forward
                continue            
            }

        }

        if {$target_y < $current_y } {
            # We have to move upwards
            while {$rover::orientation != 270} {
                rover rotate clockwise
            }
            if {[rover sense front} {
                rover move forward
                continue            
            }

        }

        # At this point, the rover is stuck...
        # Let's move ortogonally to try to walk around the obstacle
        # This approach has some limitations... improvements are pending.
        rover rotate clockwise
        while {$attempt <= 10} {
            puts "*********************************************"
            puts "ATTEMPT #$attempt"
            if {[rover sense right]} {
                break
            } else {
                rover move forward
                incr attempt
            }

        }

    }
}