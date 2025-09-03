# Procedure to write vital data to the server socket
set sockets [dict create]


proc writeVitalData {n} {
    global sockets
    puts "Sending message for socket [dict get $sockets $n]"
    puts [dict get $sockets $n] "HR: normal 70bpm"
    flush [dict get $sockets $n]
}

# Create a TCP client socket and connect to the server
dict set sockets 1 [socket 127.0.0.1 8888]
dict set sockets 2 [socket 127.0.0.1 8888]
dict set sockets 3 [socket 127.0.0.1 8888]
dict set sockets 4 [socket 127.0.0.1 8888]
dict set sockets 5 [socket 127.0.0.1 8888]

proc writeTo {n} {
    writeVitalData $n
}

proc writeToAll {} {
    writeVitalData 1 
    writeVitalData 2 
    writeVitalData 3 
    writeVitalData 4 
    writeVitalData 5     
}

proc simulateFailure {} {
    writeVitalData 1 
    writeVitalData 2 
    #writeVitalData 3 
    writeVitalData 4 
    writeVitalData 5     
}