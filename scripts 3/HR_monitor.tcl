# Procedure to handle vital data from the file
set bed_status [dict create]
set bed_events [dict create]

foreach bed {1 2 3 4 5} {
    dict set bed_status $bed "Initializing..."
}

proc handleVitalData {bed} {
    global bed_status
    global bed_events
    set filename "hr$bed.txt"
    set fileId [open $filename "r"]
    set data [read $fileId]
    close $fileId
    
    if {$data ne ""} {
        puts "Reading vital data from bed $bed"


        print_events

        # Cancel any outstanding event, since we just got data in the channel
        if {[dict exists $bed_events $bed]} {
            set event [dict get $bed_events $bed] 
            puts "Cancelling event $event"
            after cancel $event
            print_events
        }

        dict set bed_status $bed $data

        # Clear the file contents
        set fileId [open $filename "w"]
        close $fileId
        dict set bed_events $bed [after 30000 [list raiseWarning $bed]]
    }

}

# Procedure to raise a warning message
proc raiseWarning {bed} {
    puts "Raising warning on bed $bed"
    global bed_status
    global bed_events
    if {[dict exists $bed_events $bed]} {
        after cancel [dict get $bed_events $bed]
    }
    dict set bed_status $bed "Warning: No new vital data"
    dict set bed_events $bed [after 30000 [list raiseAlert $bed]]

    print_events


}

# Procedure to raise an alert message
proc raiseAlert {bed} {
    puts "Raising alert on bed $bed"
    global bed_status
    global bed_events
    if {[dict exists $bed_events $bed]} {
        after cancel [dict get $bed_events $bed]
    }
    dict set bed_status $bed "ALERT: Check device"
    dict set bed_events $bed [after 30000 [list raiseAlert $bed]]

    print_events

}

proc print_status {} {
    puts "*************************************"
    global bed_status
    puts "\033\[2J"; #to clean the screen
    dict for {bed status} $bed_status {
        puts "Bed#$bed => $status"
    }
    after 3000 print_status
}

proc print_events {} {
    # global bed_events
    # puts "Event list:"
    # foreach event [after info] {
    #     puts "$event => [after info $event]"
    # }
    # dict for {bed event} $bed_events {
    #     puts "Bed $bed => $event"
    # }
}

# Configure fileevents to trigger handleVitalData procedure
foreach bed {1 2 3 4 5} {
    set filename "hr$bed.txt"
    set fileId [open $filename "r"]
    fileevent $fileId readable [list handleVitalData $bed]
}

# Schedule raiseWarning and raiseAlert procedures
foreach bed {1 2 3 4 5} {
    dict set bed_events $bed [after 30000 [list raiseWarning $bed]]
    print_events
}

after 3000 print_status

vwait forever