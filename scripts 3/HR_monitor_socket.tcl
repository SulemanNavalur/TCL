# Procedure to handle vital data from the file
set bed_status [dict create]
set bed_events [dict create]


proc handleVitalData {socket} {
    global bed_status
    global bed_events
    set data [gets $socket]
    puts "Reading vital data from $socket"
    if {$data ne ""} {
        

        # Cancel any outstanding event, since we just got data in the channel
        if {[dict exists $bed_events $socket]} {
            set event [dict get $bed_events $socket] 
            puts "Cancelling event $event"
            after cancel $event
        }

        dict set bed_status $socket $data

        dict set bed_events $socket [after 30000 [list raiseWarning $socket]]
    }

}

# Procedure to raise a warning message
proc raiseWarning {socket} {
    puts "Raising warning on socket $socket"
    global bed_status
    global bed_events
    if {[dict exists $bed_events $socket]} {
        after cancel [dict get $bed_events $socket]
    }
    dict set bed_status $socket "Warning: No new vital data"
    dict set bed_events $socket [after 30000 [list raiseAlert $socket]]

}

# Procedure to raise an alert message
proc raiseAlert {socket} {
    puts "Raising alert on bed $socket"
    global bed_status
    global bed_events
    if {[dict exists $bed_events $socket]} {
        after cancel [dict get $bed_events $socket]
    }
    dict set bed_status $socket "ALERT: Check device"
    dict set bed_events $socket [after 30000 [list raiseAlert $socket]]

}

proc print_status {} {
    puts "*************************************"
    global bed_status
    puts "\033\[2J"; #to clean the screen
    dict for {bed status} $bed_status {
        puts "$bed => $status"
    }
    after 3000 print_status
}



proc serverStart {newSock addr port} {
    global bed_status
    global bed_events
    fconfigure $newSock -blocking 1
    puts "Accepted connection from $addr port $port. Socket=$newSock"
    dict set bed_status $newSock "Initializing..."
    fileevent $newSock readable [list handleVitalData $newSock]
    dict set bed_events $newSock [after 30000 [list raiseWarning $newSock]]
}


after 3000 print_status
set netSocket [socket -server serverStart 8888]
fconfigure $netSocket -blocking 1

vwait forever
